import 'package:hardware_rental/core/ui.dart';

Future<bool> customerForm(BuildContext c, Ledger l, [Customer? v]) {
  String? phone(String s) =>
      RegExp(r'^\+?[0-9]{7,15}$').hasMatch(s.replaceAll(RegExp(r'[ ()-]'), ''))
      ? null
      : 'Enter a valid phone number';
  return edit(
    c,
    l,
    v == null ? 'Register customer' : 'Edit customer',
    (f) => [
      f.field('Full name', initial: v?.name ?? ''),
      f.field('Primary phone', initial: v?.phone ?? '', validate: phone),
      f.field(
        'Secondary phone',
        initial: v?.secondary ?? '',
        optional: true,
        validate: phone,
      ),
      f.field('NIC', initial: v?.nic ?? '', optional: true),
      f.field('Address', initial: v?.address ?? '', optional: true),
      f.field('Notes', initial: v?.notes ?? '', optional: true),
    ],
    (f) => l.saveCustomer(
      Customer(
        id: v?.id ?? reference('CU', l.customers.length),
        name: f.str('Full name'),
        phone: f.str('Primary phone'),
        secondary: f.str('Secondary phone'),
        nic: f.str('NIC'),
        address: f.str('Address'),
        notes: f.str('Notes'),
        archived: v?.archived ?? false,
      ),
    ),
  );
}

Widget customers(BuildContext c, WidgetRef ref, Ledger l) {
  void show(Customer v) {
    final history = l.rentals.where((r) => r.customer == v.id);
    details(c, v.name, [
      pair('Customer ID', v.id),
      pair('Primary', v.phone),
      pair('Secondary', v.secondary),
      pair('NIC', v.nic),
      pair('Address', v.address),
      pair('Notes', v.notes),
      gap,
      const Text('Rental history'),
      if (history.isEmpty) empty(),
      for (final r in history)
        pair('${r.id} · ${date(r.start)}', label(r.status(today()))),
      gap,
      const Text('Payments & deposits'),
      for (final p in l.payments.where(
        (p) => l.rental(p.rental).customer == v.id,
      ))
        pair(
          '${p.rental} · ${date(p.date)} · ${label(p.method)}',
          l.cash(p.amount),
        ),
      for (final d in l.deposits.where(
        (d) => l.rental(d.rental).customer == v.id,
      ))
        pair('${d.rental} · ${label(d.kind)}', l.cash(d.amount)),
    ]);
  }

  return Records(
    ['Customer', 'Phone', 'ID', 'Status'],
    [
      for (final v in l.customers)
        RecordRow(
          [v.name, v.phone, v.id, v.archived ? 'Archived' : 'Active'],
          search: '${v.nic} ${v.secondary}',
          open: () => show(v),
          actions: [
            IconButton(
              tooltip: 'Details',
              onPressed: () => show(v),
              icon: const Icon(Icons.info_outline),
            ),
            IconButton(
              tooltip: 'Edit',
              onPressed: () => customerForm(c, l, v),
              icon: const Icon(Icons.edit_outlined),
            ),
            IconButton(
              tooltip: v.archived ? 'Restore' : 'Archive',
              onPressed: () async {
                if ((v.archived ||
                        await confirm(c, 'Archive ${v.name}?', [
                          const Text(
                            'Rental and payment history will be kept.',
                          ),
                        ], yes: 'Archive')) &&
                    c.mounted) {
                  await change(
                    c,
                    ref,
                    l,
                    () => l.saveCustomer(v.copyWith(archived: !v.archived)),
                    'Customer updated',
                  );
                }
              },
              icon: Icon(
                v.archived ? Icons.unarchive_outlined : Icons.archive_outlined,
              ),
            ),
          ],
        ),
    ],
    statusColumn: 3,
    create: action('Register customer', () => customerForm(c, l)),
  );
}
