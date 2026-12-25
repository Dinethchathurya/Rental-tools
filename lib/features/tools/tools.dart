import 'package:hardware_rental/core/ui.dart';

Widget tools(BuildContext c, Ledger l) {
  final cats = {for (final v in l.categories) v.id: v.name};
  void form([Tool? t]) async {
    if (cats.isEmpty) {
      details(c, 'Category required', [const Text('Create a category first.')]);
      return;
    }
    final locked =
        t?.status == Availability.maintenance ||
        t?.status == Availability.rented;
    await edit(
      c,
      l,
      t == null ? 'Add tool' : 'Edit tool',
      (f) => [
        FlowGrid([
          f.field('Inventory code', initial: t?.code ?? ''),
          f.field('Tool name', initial: t?.name ?? ''),
        ], min: 200),
        f.pick('Category', cats, initial: t?.category ?? cats.keys.first),
        f.field('Description', initial: t?.description ?? '', optional: true),
        FlowGrid([
          f.field('Brand', initial: t?.brand ?? ''),
          f.field('Model', initial: t?.model ?? ''),
        ], min: 200),
        FlowGrid([
          f.price('Daily rate', t?.rate ?? 0, true),
          f.price('Deposit', t?.deposit ?? 0),
        ], min: 200),
        f.pick('Condition', {
          for (final v in Condition.values) v: label(v),
        }, initial: t?.condition ?? Condition.good),
        if (!locked)
          f.pick('Status', {
            Availability.available: 'Available',
            Availability.inactive: 'Inactive',
          }, initial: t?.status ?? Availability.available)
        else
          Text('Status managed by ${label(t!.status)} workflow'),
        f.field('Notes', optional: true, initial: t?.notes ?? ''),
      ],
      (f) => l.saveTool(
        Tool(
          id: t?.id ?? reference('TL', l.tools.length),
          code: f.str('Inventory code'),
          name: f.str('Tool name'),
          category: f.get('Category'),
          description: f.str('Description'),
          brand: f.str('Brand'),
          model: f.str('Model'),
          rate: f.amount('Daily rate'),
          deposit: f.amount('Deposit'),
          condition: f.get('Condition'),
          status: locked ? t!.status : f.get('Status'),
          notes: f.str('Notes'),
        ),
      ),
      review: (f) => [
        pair('Unit', f.str('Inventory code')),
        pair('Rate', l.cash(f.amount('Daily rate'))),
        if (!locked && f.values['Status'] == Availability.inactive)
          const Text('This will archive the unit and keep its history.'),
      ],
    );
  }

  void show(Tool t) {
    final history = l.rentals.where((r) => r.items.any((i) => i.tool == t.id));
    details(c, '${t.brand} ${t.name}', [
      pair('ID / code', '${t.id} / ${t.code}'),
      pair('Category', cats[t.category]!),
      pair('Model', t.model),
      pair('Description', t.description),
      pair('Condition', label(t.condition)),
      pair('Status', label(t.status)),
      pair('Rate', l.cash(t.rate)),
      pair('Deposit', l.cash(t.deposit)),
      pair('Notes', t.notes),
      gap,
      const Text('Rental history'),
      if (history.isEmpty) empty(),
      for (final r in history)
        pair(
          '${r.id} · ${l.customer(r.customer).name}',
          '${date(r.start)} · ${label(r.status(today()))}',
        ),
    ]);
  }

  return Records(
    ['Tool', 'Code', 'Category', 'Daily rate', 'Status'],
    [
      for (final t in l.tools)
        RecordRow(
          [
            '${t.brand} ${t.name}',
            t.code,
            cats[t.category]!,
            l.cash(t.rate),
            label(t.status),
          ],
          search: '${t.model} ${t.id}',
          filters: [cats[t.category]!, label(t.status)],
          open: () => show(t),
          actions: [
            IconButton(
              tooltip: 'Details',
              onPressed: () => show(t),
              icon: const Icon(Icons.info_outline),
            ),
            IconButton(
              tooltip: 'Edit',
              onPressed: () => form(t),
              icon: const Icon(Icons.edit_outlined),
            ),
          ],
        ),
    ],
    statusColumn: 4,
    filters: {
      'All categories': cats.values.toList(),
      'All statuses': Availability.values.map(label).toList(),
    },
    create: action('Add tool', form),
  );
}
