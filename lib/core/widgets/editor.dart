import 'package:hardware_rental/core/ui.dart';

typedef Draft = List<Widget> Function(EditorState form);
typedef Save = Ledger Function(EditorState form);
Future<bool> edit(
  BuildContext context,
  Ledger data,
  String title,
  Draft fields,
  Save save, {
  String submit = 'Save',
  Draft? review,
}) async =>
    await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => Editor(data, title, fields, save, submit, review),
    ) ??
    false;

class Editor extends ConsumerStatefulWidget {
  const Editor(
    this.data,
    this.title,
    this.fields,
    this.save,
    this.submit,
    this.review, {
    super.key,
  });
  final Ledger data;
  final String title, submit;
  final Draft fields;
  final Draft? review;
  final Save save;
  @override
  EditorState createState() => EditorState();
}

class EditorState extends ConsumerState<Editor> {
  final key = GlobalKey<FormState>();
  final values = <String, Object>{};
  late Ledger data = widget.data;
  bool busy = false;
  String? error;
  String str(String k) => values[k]?.toString().trim() ?? '';
  int amount(String k) => parseMoney(str(k)) ?? 0;
  T get<T>(String k) => values[k] as T;
  void put(String k, Object v) => setState(() => values[k] = v);
  Widget field(
    String k, {
    String? title,
    String initial = '',
    bool optional = false,
    bool cash = false,
    bool positive = false,
    String? Function(String)? validate,
  }) {
    values.putIfAbsent(k, () => initial);
    return TextFormField(
      key: ValueKey(k),
      initialValue: str(k),
      textInputAction: TextInputAction.next,
      keyboardType: cash
          ? const TextInputType.numberWithOptions(decimal: true)
          : null,
      decoration: InputDecoration(
        labelText: title ?? k,
        suffixText: cash ? data.settings.currency : null,
      ),
      onChanged: (s) => put(k, s),
      validator: (v) {
        final s = v!.trim();
        if (s.isEmpty) return optional ? null : 'Required';
        if (cash && (parseMoney(s) == null || (positive && amount(k) == 0))) {
          return positive ? 'Enter a positive rate' : 'Enter a valid amount';
        }
        return validate?.call(s);
      },
    );
  }

  Widget price(
    String k, [
    int initial = 0,
    bool positive = false,
    String? title,
  ]) => field(
    k,
    title: title,
    initial: (initial / 100).toStringAsFixed(2),
    cash: true,
    positive: positive,
    optional: !positive,
  );
  Widget pick<T extends Object>(
    String k,
    Map<T, String> options, {
    T? initial,
    String? title,
  }) {
    if (initial != null) values.putIfAbsent(k, () => initial);
    return DropdownButtonFormField<T>(
      key: ValueKey((k, values[k])),
      initialValue: values[k] as T?,
      isExpanded: true,
      decoration: InputDecoration(labelText: title ?? k),
      items: [
        for (final e in options.entries)
          DropdownMenuItem(
            value: e.key,
            child: Text(e.value, overflow: TextOverflow.ellipsis),
          ),
      ],
      validator: (v) => v == null ? 'Choose an option' : null,
      onChanged: (v) {
        if (v != null) put(k, v);
      },
    );
  }

  Widget method() => pick('Payment method', {
    for (final m in Method.values)
      if (m != Method.deposit) m: label(m),
  }, initial: Method.cash);
  Widget calendar(String k, DateTime initial, {bool future = false}) {
    values.putIfAbsent(k, () => initial);
    return OutlinedButton.icon(
      key: ValueKey(k),
      onPressed: () async {
        final d = await showDatePicker(
          context: context,
          initialDate: get<DateTime>(k),
          firstDate: DateTime(2000),
          lastDate: future ? DateTime(2100) : today(),
        );
        if (d != null && mounted) put(k, day(d));
      },
      icon: const Icon(Icons.calendar_today_outlined, size: 17),
      label: Text('$k · ${date(get(k))}'),
    );
  }

  Future<void> submit() async {
    if (busy || !key.currentState!.validate()) return;
    setState(() {
      busy = true;
      error = null;
    });
    try {
      final next = widget.save(this);
      if (widget.review != null &&
          !await confirm(
            context,
            'Review ${widget.title.toLowerCase()}',
            widget.review!(this),
          )) {
        return;
      }
      if (!mounted) return;
      await ref.read(ledger.notifier).save(data, next);
      if (mounted) {
        Navigator.pop(context, true);
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('${widget.title} saved')));
      }
    } on FormatException catch (e) {
      error = e.message;
    } catch (e) {
      error = 'Unable to save. $e';
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    insetPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
    title: Text(widget.title),
    content: SizedBox(
      width: 540,
      child: SingleChildScrollView(
        child: Form(
          key: key,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final w in widget.fields(this))
                Padding(
                  key: w.key,
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  child: w,
                ),
            ],
          ),
        ),
      ),
    ),
    actions: [
      if (error != null)
        Text(
          error!,
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
      TextButton(
        onPressed: busy ? null : () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(onPressed: busy ? null : submit, child: Text(widget.submit)),
    ],
  );
}

Future<void> change(
  BuildContext c,
  WidgetRef ref,
  Ledger data,
  Ledger Function() operation,
  String message,
) async {
  final bar = ScaffoldMessenger.of(c);
  try {
    await ref.read(ledger.notifier).save(data, operation());
  } on FormatException catch (e) {
    message = e.message;
  } catch (e) {
    message = 'Unable to save. $e';
  }
  bar.showSnackBar(SnackBar(content: Text(message)));
}
