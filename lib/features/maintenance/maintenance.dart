import 'package:hardware_rental/core/ui.dart';

Widget maintenance(BuildContext c, Ledger l) {
  void form([MaintenanceRecord? m]) {
    final options = {
      for (final t in l.tools)
        if (t.status == Availability.available) t.id: '${t.code} · ${t.name}',
    };
    if (m == null && options.isEmpty) {
      details(c, 'No available units', [
        const Text('Return rented tools before servicing.'),
      ]);
      return;
    }
    edit(
      c,
      l,
      m == null ? 'Start maintenance' : 'Complete maintenance',
      (f) => [
        if (m == null) ...[
          f.pick('Tool', options),
          f.field('Reason'),
          f.calendar('Service start', today()),
        ] else ...[
          Text(m.reason),
          f.calendar('Completed', today()),
        ],
        f.price('Cost', m?.cost ?? 0),
      ],
      (f) => l.serviceTool(
        m == null
            ? MaintenanceRecord(
                id: reference('M', l.service.length),
                tool: f.get('Tool'),
                reason: f.str('Reason'),
                start: f.get('Service start'),
                end: null,
                cost: f.amount('Cost'),
              )
            : m.copyWith(end: f.get('Completed'), cost: f.amount('Cost')),
        today(),
      ),
    );
  }

  return Records(
    ['Tool', 'Reason', 'Started', 'Completed', 'Cost'],
    [
      for (final m in l.service)
        RecordRow(
          [
            '${l.tool(m.tool).code} · ${l.tool(m.tool).name}',
            m.reason,
            m.start,
            m.end == null ? 'In service' : date(m.end!),
            l.cash(m.cost),
          ],
          filters: [m.end == null ? 'In service' : 'Completed'],
          actions: [
            if (m.end == null)
              TextButton(
                onPressed: () => form(m),
                child: const Text('Complete'),
              ),
          ],
        ),
    ],
    filters: const {
      'All records': ['In service', 'Completed'],
    },
    create: action('Start maintenance', form),
  );
}
