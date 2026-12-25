import 'package:hardware_rental/core/ui.dart';

List<Widget> transactions(Ledger l, Rental r) => [
  for (final p in l.payments.where((p) => p.rental == r.id))
    pair('${date(p.date)} · ${label(p.method)}', l.cash(p.amount)),
  for (final d in l.deposits.where((d) => d.rental == r.id))
    pair(
      '${date(d.date)} · Deposit ${label(d.kind).toLowerCase()}',
      l.cash(d.amount),
    ),
];
List<Widget> settlement(EditorState f, Ledger l, Rental r) => [
  pair('Outstanding', l.cash(l.balance(r, today()))),
  pair('Deposit held', l.cash(l.held(r.id))),
  f.price('Payment'),
  if (l.held(r.id) > 0) ...[
    f.price('Apply deposit'),
    f.price('Refund deposit'),
  ],
  f.method(),
  pair(
    'Remaining balance',
    l.cash(
      l.balance(r, today()) - f.amount('Payment') - f.amount('Apply deposit'),
    ),
  ),
  pair(
    'Remaining deposit',
    l.cash(
      l.held(r.id) - f.amount('Apply deposit') - f.amount('Refund deposit'),
    ),
  ),
];
Ledger pay(EditorState f, Ledger l, Rental r) => l.settle(
  r.id,
  f.amount('Payment'),
  f.amount('Apply deposit'),
  f.amount('Refund deposit'),
  f.get('Payment method'),
  today(),
);
List<Widget> receipt(EditorState f) => [
  for (final k in ['Payment', 'Apply deposit', 'Refund deposit'])
    pair(k, f.data.cash(f.amount(k))),
  pair('Method', label(f.get<Method>('Payment method'))),
];
Widget payments(BuildContext c, Ledger l) {
  void post(Rental r) => edit(
    c,
    l,
    'Record payment',
    (f) => [
      Text('${r.id} · ${l.customer(r.customer).name}'),
      ...settlement(f, l, r),
    ],
    (f) {
      check(
        f.amount('Payment') +
                f.amount('Apply deposit') +
                f.amount('Refund deposit') >
            0,
        'Enter a payment, deduction or refund',
      );
      return pay(f, l, r);
    },
    submit: 'Review payment',
    review: receipt,
  );
  return Records(
    ['Rental', 'Customer', 'Paid', 'Outstanding', 'Held'],
    [
      for (final r in l.rentals)
        RecordRow(
          [
            r.id,
            l.customer(r.customer).name,
            l.cash(l.paid(r.id)),
            l.cash(l.balance(r, today())),
            l.cash(l.held(r.id)),
          ],
          filters: [
            if (l.balance(r, today()) > 0) 'Outstanding',
            if (l.held(r.id) > 0) 'Deposit held',
            if (l.balance(r, today()) == 0) 'Settled',
          ],
          actions: [
            TextButton(
              onPressed: () =>
                  details(c, '${r.id} history', [...transactions(l, r)]),
              child: const Text('History'),
            ),
            if (l.balance(r, today()) + l.held(r.id) > 0)
              TextButton(onPressed: () => post(r), child: const Text('Settle')),
          ],
        ),
    ],
    filters: const {
      'All accounts': ['Outstanding', 'Deposit held', 'Settled'],
    },
  );
}
