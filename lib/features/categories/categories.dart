import 'package:hardware_rental/core/ui.dart';

Widget categories(BuildContext c, WidgetRef ref, Ledger l) {
  void form([Category? v]) => edit(
    c,
    l,
    v == null ? 'Add category' : 'Edit category',
    (f) => [f.field('Category name', initial: v?.name ?? '')],
    (f) => l.saveCategory(
      Category(
        id: v?.id ?? 'C${DateTime.now().microsecondsSinceEpoch}',
        name: f.str('Category name'),
      ),
    ),
  );
  return Records(
    ['Category', 'Units'],
    [
      for (final v in l.categories)
        RecordRow(
          [v.name, l.tools.where((t) => t.category == v.id).length],
          actions: [
            IconButton(
              tooltip: 'Edit',
              onPressed: () => form(v),
              icon: const Icon(Icons.edit_outlined),
            ),
            IconButton(
              tooltip: 'Delete',
              onPressed: () async {
                if (await confirm(c, 'Delete ${v.name}?', [
                      const Text('Only empty categories can be removed.'),
                    ], yes: 'Delete') &&
                    c.mounted) {
                  await change(
                    c,
                    ref,
                    l,
                    () => l.saveCategory(v, remove: true),
                    'Category deleted',
                  );
                }
              },
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ),
    ],
    create: action('Add category', form),
  );
}
