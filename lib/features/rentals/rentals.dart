import 'package:hardware_rental/core/ui.dart';
import 'package:hardware_rental/features/customers/customers.dart';
import 'package:hardware_rental/features/returns/returns.dart';
import 'package:hardware_rental/features/payments/payments.dart';

List<Widget> breakdown(Ledger l, Rental r) => [
  pair('Reference', r.id),
  pair('Customer', l.customer(r.customer).name),
  pair('Start', date(r.start)),
  pair('Due', date(r.due)),
  for (final i in r.items) ...[
    const Divider(),
    Text(i.label),
    pair('${r.days} days × ${l.cash(i.rate)}', l.cash(i.rate * r.days)),
    if (i.returned != null)
      pair('Returned ${date(i.returned!)}', label(i.condition!)),
  ],
  const Divider(),
  pair('Agreed hire', l.cash(r.base)),
  pair('Extra days', l.cash(r.late(today()))),
  pair('Damage', l.cash(r.damage)),
  pair('Discount', l.cash(r.discount)),
  pair('Total', l.cash(r.total(today()))),
  pair('Paid', l.cash(l.paid(r.id))),
  pair('Balance', l.cash(l.balance(r, today()))),
  pair('Deposit held', l.cash(l.held(r.id))),
  if (r.notes.isNotEmpty) Text(r.notes),
];
void rentalInfo(BuildContext c, Ledger l, Rental r) => details(
  c,
  '${r.id} · ${label(r.status(today()))}',
  [...breakdown(l, r), gap, const Text('Transactions'), ...transactions(l, r)],
);
void newRental(BuildContext c, Ledger l) {
  final now = today();
  final available = l.tools.where((t) => t.status == Availability.available);
  if (available.isEmpty) {
    details(c, 'No available tools', [
      const Text('Add a tool or process a return first.'),
    ]);
    return;
  }
  Iterable<Tool> chosen(EditorState f) =>
      available.where((t) => f.values[t.id] == true);
  Rental draft(EditorState f) => Rental(
    id: reference('R', l.rentals.length),
    customer: f.get('Customer'),
    start: f.get('Start'),
    due: f.get('Due'),
    minimum: l.settings.minimum,
    discount: f.amount('Discount'),
    notes: f.str('Notes'),
    cancelled: false,
    items: [
      for (final t in chosen(f))
        RentalItem(
          tool: t.id,
          label: '${t.brand} ${t.name} · ${t.code}',
          rate: f.amount('rate${t.id}'),
          returned: null,
          condition: null,
          damage: 0,
        ),
    ],
  );
  Ledger result(EditorState f) => f.data.issue(
    draft(f),
    f.amount('Deposit received'),
    f.amount('Initial payment'),
    f.get('Payment method'),
    now,
  );
  edit(
    c,
    l,
    'New rental',
    (f) => [
      f.pick('Customer', {
        for (final v in f.data.customers)
          if (!v.archived) v.id: '${v.name} · ${v.phone}',
      }),
      TextButton.icon(
        onPressed: () async {
          if (await customerForm(f.context, f.data) && f.mounted) {
            f.data = f.ref.read(ledger).requireValue;
            f.put('Customer', f.data.customers.first.id);
          }
        },
        icon: const Icon(Icons.person_add_alt),
        label: const Text('Register customer'),
      ),
      FlowGrid([
        f.calendar('Start', now),
        f.calendar('Due', shift(now, 1), future: true),
      ], min: 210),
      Text(
        'Calendar days • minimum ${l.settings.minimum} • extra days billed at the agreed rate',
      ),
      const Text(
        'Available tools',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      for (final t in available) ...[
        CheckboxListTile(
          key: ValueKey(t.id),
          contentPadding: EdgeInsets.zero,
          value: f.values[t.id] == true,
          onChanged: (v) => f.put(t.id, v!),
          title: Text('${t.brand} ${t.name}'),
          subtitle: Text('${t.code} · ${l.cash(t.rate)} / day'),
        ),
        if (f.values[t.id] == true)
          f.price('rate${t.id}', t.rate, true, 'Agreed daily rate · ${t.code}'),
      ],
      pair('Suggested deposit', l.cash(chosen(f).map((t) => t.deposit).sum)),
      f.price('Discount'),
      f.price('Deposit received'),
      f.price('Initial payment'),
      f.method(),
      f.field('Notes', optional: true),
    ],
    result,
    submit: 'Review rental',
    review: (f) => [
      ...breakdown(result(f), draft(f)),
      pair('Method', label(f.get<Method>('Payment method'))),
    ],
  );
}

Widget rentals(BuildContext c, WidgetRef ref, Ledger l) => Records(
  ['Rental', 'Customer', 'Due', 'Status', 'Balance'],
  [
    for (final r in l.rentals)
      RecordRow(
        [
          r.id,
          l.customer(r.customer).name,
          r.due,
          label(r.status(today())),
          l.cash(l.balance(r, today())),
        ],
        search: r.items.map((i) => i.label).join(' '),
        filters: [label(r.status(today())), if (r.open.isNotEmpty) 'All open'],
        open: () => rentalInfo(c, l, r),
        actions: [
          TextButton(
            onPressed: () => rentalInfo(c, l, r),
            child: const Text('View'),
          ),
          if (r.open.isNotEmpty)
            TextButton(
              onPressed: () => processReturn(c, l, r),
              child: const Text('Return'),
            ),
          if (r.open.length == r.items.length && l.paid(r.id) == 0)
            IconButton(
              tooltip: 'Cancel rental',
              onPressed: () async {
                if (await confirm(c, 'Cancel ${r.id}?', [
                      pair('Refund deposit in cash', l.cash(l.held(r.id))),
                    ], yes: 'Cancel rental') &&
                    c.mounted) {
                  await change(
                    c,
                    ref,
                    l,
                    () => l.cancel(r, today()),
                    'Rental cancelled',
                  );
                }
              },
              icon: const Icon(Icons.cancel_outlined),
            ),
        ],
      ),
  ],
  filters: {
    'All rentals': ['All open', ...RentalStatus.values.map(label)],
  },
  statusColumn: 3,
  create: action('New rental', () => newRental(c, l)),
);
