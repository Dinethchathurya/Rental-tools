import 'package:hardware_rental/core/ui.dart';
import 'package:hardware_rental/features/payments/payments.dart';
import 'package:hardware_rental/features/rentals/rentals.dart';

String timing(Rental r) => r.due.isBefore(today())
    ? 'Overdue'
    : r.due == today()
    ? 'Today'
    : 'Upcoming';
Widget returns(BuildContext c, Ledger l) => Records(
  ['Rental', 'Customer', 'Due', 'When', 'Units'],
  [
    for (final r in l.rentals)
      if (r.open.isNotEmpty)
        RecordRow(
          [r.id, l.customer(r.customer).name, r.due, timing(r), r.open.length],
          search: r.open.map((i) => i.label).join(' '),
          filters: [timing(r)],
          actions: [
            TextButton(
              onPressed: () => processReturn(c, l, r),
              child: const Text('Return'),
            ),
          ],
        ),
  ],
  filters: const {
    'All returns': ['Today', 'Upcoming', 'Overdue'],
  },
  statusColumn: 3,
);
void processReturn(BuildContext c, Ledger l, Rental r) {
  Ledger returned(EditorState f) => l.receive(
    r.id,
    {
      for (final i in r.open)
        if (f.values[i.tool] == true)
          i.tool: f.get<Condition>('condition${i.tool}'),
    },
    f.get('Actual return'),
    f.amount('Damage charge'),
    f.amount('Additional discount'),
    today(),
  );
  Ledger result(EditorState f) => pay(f, returned(f), r);
  edit(
    c,
    l,
    'Return tools',
    (f) {
      final fields = <Widget>[
        Text('${r.id} · ${l.customer(r.customer).name}'),
        f.calendar('Actual return', today()),
        for (final i in r.open) ...[
          CheckboxListTile(
            key: ValueKey(i.tool),
            title: Text(i.label),
            value: f.values[i.tool] == true,
            onChanged: (v) => f.put(i.tool, v!),
          ),
          if (f.values[i.tool] == true)
            f.pick(
              'condition${i.tool}',
              {for (final v in Condition.values) v: label(v)},
              title: 'Condition',
              initial: Condition.good,
            ),
        ],
        const Text(
          'Damaged tools enter maintenance. Apply a shared damage charge to the first selected unit.',
        ),
        f.price('Damage charge'),
        f.price('Additional discount'),
      ];
      var preview = l;
      try {
        preview = returned(f);
      } on FormatException catch (e) {
        fields.add(Text(e.message));
      }
      final next = preview.rental(r.id);
      return [
        ...fields,
        pair('Agreed hire', l.cash(next.base)),
        pair('Extra days', l.cash(next.late(today()))),
        ...settlement(f, preview, next),
      ];
    },
    result,
    submit: 'Review return',
    review: (f) {
      final next = result(f);
      return [...breakdown(next, next.rental(r.id)), ...receipt(f)];
    },
  );
}
