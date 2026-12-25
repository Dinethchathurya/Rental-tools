import 'package:hardware_rental/core/ui.dart';

String label(Enum e) => switch (e.name) {
  'bankTransfer' => 'Bank transfer',
  'maintenance' => 'Under maintenance',
  final s => s[0].toUpperCase() + s.substring(1),
};
const gap = SizedBox(height: 16);

class Panel extends StatelessWidget {
  const Panel(this.children, {super.key, this.title});
  final List<Widget> children;
  final String? title;
  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (title != null) ...[
            Text(title!, style: Theme.of(context).textTheme.titleMedium),
            gap,
          ],
          ...children,
        ],
      ),
    ),
  );
}

class FlowGrid extends StatelessWidget {
  const FlowGrid(this.children, {super.key, this.min = 340, this.max = 2});
  final List<Widget> children;
  final double min;
  final int max;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (c, b) {
      final n = ((b.maxWidth + 16) / (min + 16)).floor().clamp(1, max);
      return Wrap(
        spacing: 16,
        runSpacing: 16,
        children: [
          for (final w in children)
            SizedBox(width: (b.maxWidth - 16 * (n - 1)) / n, child: w),
        ],
      );
    },
  );
}

Widget pair(String name, String value) => Padding(
  padding: const EdgeInsets.symmetric(vertical: 6),
  child: Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(child: Text(name)),
      const SizedBox(width: 8),
      Flexible(
        child: Text(
          value,
          textAlign: TextAlign.end,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    ],
  ),
);
Widget badge(String s) {
  final color = switch (s) {
    'Overdue' || 'Damaged' => 0xffa72d29,
    'Under maintenance' || 'Worn' => 0xff854900,
    'Rented' || 'Active' => 0xff23549d,
    'Cancelled' || 'Inactive' || 'Archived' => 0xff475569,
    _ => 0xff06674f,
  };
  return DecoratedBox(
    decoration: BoxDecoration(
      color: Color.alphaBlend(
        Color(color).withValues(alpha: .12),
        Colors.white,
      ),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Text(
        s,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 12,
          color: Color(color),
        ),
      ),
    ),
  );
}

Widget action(String title, VoidCallback run, [IconData icon = Icons.add]) =>
    FilledButton.icon(
      onPressed: run,
      icon: Icon(icon, size: 19),
      label: Text(title),
    );
Widget empty([String s = 'No matching records']) => Padding(
  padding: const EdgeInsets.all(24),
  child: Center(child: Text(s)),
);
Future<bool> confirm(
  BuildContext context,
  String title,
  List<Widget> body, {
  String yes = 'Confirm',
}) async =>
    await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(title),
        scrollable: true,
        content: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: body,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: const Text('Back'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: Text(yes),
          ),
        ],
      ),
    ) ??
    false;
Future<void> details(BuildContext context, String title, List<Widget> body) =>
    showDialog<void>(
      context: context,
      builder: (c) => AlertDialog(
        scrollable: true,
        title: Text(title),
        content: SizedBox(
          width: 520,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: body,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: const Text('Close'),
          ),
        ],
      ),
    );

class RecordRow {
  RecordRow(
    this.cells, {
    this.actions = const [],
    this.search = '',
    this.filters = const [],
    this.open,
  });
  final List<Object> cells;
  final List<Widget> actions;
  final String search;
  final List<String> filters;
  final VoidCallback? open;
}

class Records extends StatefulWidget {
  const Records(
    this.headings,
    this.rows, {
    super.key,
    this.filters = const {},
    this.create,
    this.statusColumn = -1,
    this.initial,
  });
  final List<String> headings;
  final List<RecordRow> rows;
  final Map<String, List<String>> filters;
  final Widget? create;
  final int statusColumn;
  final String? initial;
  @override
  State<Records> createState() => _RecordsState();
}

class _RecordsState extends State<Records> {
  String query = '';
  int? sort;
  bool asc = true;
  late final Map<String, String> selected = {
    if (widget.initial != null) widget.filters.keys.first: widget.initial!,
  };
  @override
  Widget build(BuildContext context) {
    final rows = widget.rows
        .where(
          (r) =>
              ('${r.cells.join(' ')} ${r.search}').toLowerCase().contains(
                query,
              ) &&
              selected.values.every(r.filters.contains),
        )
        .toList();
    if (sort != null) {
      rows.sort((a, b) {
        Object sortable(Object value) {
          if (value is String &&
              RegExp(r'^[A-Z]{3} [0-9,]+[.]\d{2}$').hasMatch(value)) {
            return int.parse(value.substring(4).replaceAll(RegExp('[,.]'), ''));
          }
          return value;
        }

        final x = sortable(a.cells[sort!]), y = sortable(b.cells[sort!]);
        return (asc ? 1 : -1) *
            (x is num && y is num
                ? x.compareTo(y)
                : x is DateTime && y is DateTime
                ? x.compareTo(y)
                : x.toString().compareTo(y.toString()));
      });
    }
    Widget cell(RecordRow row, int i) {
      final v = row.cells[i];
      return i == widget.statusColumn
          ? badge('$v')
          : Text(
              v is DateTime ? date(v) : '$v',
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(
              width: 270,
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Search records',
                  prefixIcon: Icon(Icons.search),
                ),
                onChanged: (v) =>
                    setState(() => query = v.trim().toLowerCase()),
              ),
            ),
            for (final f in widget.filters.entries)
              DropdownMenu<String>(
                width: 195,
                hintText: f.key,
                initialSelection: selected[f.key],
                selectOnly: true,
                dropdownMenuEntries: [
                  for (final v in ['', ...f.value])
                    DropdownMenuEntry(value: v, label: v.isEmpty ? f.key : v),
                ],
                onSelected: (v) => setState(() {
                  if (v == null || v.isEmpty) {
                    selected.remove(f.key);
                  } else {
                    selected[f.key] = v;
                  }
                }),
              ),
            ?widget.create,
          ],
        ),
        gap,
        if (rows.isEmpty)
          empty()
        else
          LayoutBuilder(
            builder: (context, b) {
              if (b.maxWidth < 760) {
                return Column(
                  children: [
                    for (final r in rows)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: InkWell(
                          onTap: r.open,
                          child: Panel([
                            for (final (i, h) in widget.headings.indexed)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 4,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(child: Text(h)),
                                    Expanded(
                                      flex: 2,
                                      child: Align(
                                        alignment: Alignment.centerRight,
                                        child: cell(r, i),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            Wrap(
                              alignment: WrapAlignment.end,
                              children: r.actions,
                            ),
                          ]),
                        ),
                      ),
                  ],
                );
              }
              return Card(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minWidth: b.maxWidth),
                    child: DataTable(
                      columnSpacing: 22,
                      dataRowMaxHeight: 84,
                      showCheckboxColumn: false,
                      sortColumnIndex: sort,
                      sortAscending: asc,
                      columns: [
                        for (final h in widget.headings)
                          DataColumn(
                            label: Text(h),
                            onSort: (i, a) => setState(() {
                              sort = i;
                              asc = a;
                            }),
                          ),
                        const DataColumn(label: Text('')),
                      ],
                      rows: [
                        for (final r in rows)
                          DataRow(
                            onSelectChanged: r.open == null
                                ? null
                                : (_) => r.open!(),
                            cells: [
                              for (var i = 0; i < r.cells.length; i++)
                                DataCell(
                                  ConstrainedBox(
                                    constraints: const BoxConstraints(
                                      maxWidth: 210,
                                    ),
                                    child: cell(r, i),
                                  ),
                                ),
                              DataCell(
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: r.actions,
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}
