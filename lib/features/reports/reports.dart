import 'package:hardware_rental/core/ui.dart';
import 'package:hardware_rental/features/dashboard/dashboard.dart';
import 'package:hardware_rental/features/rentals/rentals.dart';

class Reports extends StatefulWidget {
  const Reports(this.l, {super.key});
  final Ledger l;
  @override
  State<Reports> createState() => _ReportsState();
}

class _ReportsState extends State<Reports> {
  DateTime end = today();
  late DateTime start = DateTime.utc(end.year, end.month);
  int tab = 0;
  bool inside(DateTime d) => !d.isBefore(start) && !d.isAfter(end);
  @override
  Widget build(BuildContext context) {
    final l = widget.l;
    final period = l.rentals.where((r) => inside(r.start));
    final service = l.service.where((m) => inside(m.end ?? m.start));
    final stats = [
      for (final t in l.tools)
        (
          t,
          l.rentals
              .where(
                (r) =>
                    !r.cancelled &&
                    inside(r.start) &&
                    r.items.any((i) => i.tool == t.id),
              )
              .length,
          l.rentals
              .where((r) => !r.cancelled)
              .expand(
                (r) => r.items.where((i) => i.tool == t.id).map((i) {
                  final from = r.start.isBefore(start) ? start : r.start;
                  final until = i.returned ?? shift(today(), 1);
                  final stop = until == r.start ? shift(until, 1) : until;
                  return (stop.isAfter(shift(end, 1)) ? shift(end, 1) : stop)
                      .difference(from)
                      .inDays
                      .clamp(0, end.difference(start).inDays + 1);
                }),
              )
              .sum,
        ),
    ]..sort((a, b) => b.$2.compareTo(a.$2));
    final rows = switch (tab) {
      1 => l.rentals.where((r) => l.balance(r, today()) > 0),
      2 => l.rentals.where((r) => r.status(today()) == RentalStatus.overdue),
      _ => period,
    };
    const tabs = [
      'Rentals',
      'Outstanding now',
      'Overdue now',
      'Tool utilisation',
      'Maintenance',
      'Receipts',
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: [
            OutlinedButton(
              onPressed: () => setState(() => start = end = today()),
              child: const Text('Today'),
            ),
            OutlinedButton(
              onPressed: () => setState(() {
                end = today();
                start = DateTime.utc(end.year, end.month);
              }),
              child: const Text('This month'),
            ),
            action('Date range', () async {
              final range = await showDateRangePicker(
                context: context,
                firstDate: DateTime(2000),
                lastDate: today(),
                initialDateRange: DateTimeRange(start: start, end: end),
              );
              if (range != null && mounted) {
                setState(() {
                  start = day(range.start);
                  end = day(range.end);
                });
              }
            }, Icons.date_range),
          ],
        ),
        gap,
        Text('${date(start)} – ${date(end)}'),
        gap,
        FlowGrid([
          RevenueChart(l, start, end),
          Panel([
            pair('Rental transactions', '${period.length}'),
            pair('Maintenance costs', l.cash(service.map((m) => m.cost).sum)),
            pair(
              'Deposit refunds',
              l.cash(
                l.deposits
                    .where((d) => inside(d.date) && d.kind == Movement.refunded)
                    .map((d) => d.amount)
                    .sum,
              ),
            ),
            pair(
              'Damage on returns',
              l.cash(
                l.rentals
                    .expand((r) => r.items)
                    .where((i) => i.returned != null && inside(i.returned!))
                    .map((i) => i.damage)
                    .sum,
              ),
            ),
            gap,
            const Text('Most rented tools'),
            for (final v in stats.where((v) => v.$2 > 0).take(3))
              pair('${v.$1.name} · ${v.$1.code}', '${v.$2} hires'),
          ], title: 'Period summary'),
        ]),
        gap,
        Wrap(
          spacing: 8,
          children: [
            for (final (i, t) in tabs.indexed)
              ChoiceChip(
                label: Text(t),
                selected: i == tab,
                onSelected: (_) => setState(() => tab = i),
              ),
          ],
        ),
        gap,
        if (tab == 3)
          Records(
            key: const ValueKey(3),
            ['Tool', 'Code', 'Hires', 'Days used'],
            [
              for (final v in stats)
                RecordRow([v.$1.name, v.$1.code, v.$2, v.$3]),
            ],
          )
        else if (tab == 4)
          Records(
            key: const ValueKey(4),
            ['Tool', 'Reason', 'Booked', 'Cost'],
            [
              for (final m in service)
                RecordRow([
                  l.tool(m.tool).code,
                  m.reason,
                  m.end ?? m.start,
                  l.cash(m.cost),
                ]),
            ],
          )
        else if (tab == 5)
          Records(
            key: const ValueKey(5),
            ['Date', 'Rental', 'Method', 'Amount'],
            [
              for (final p in l.payments)
                if (inside(p.date))
                  RecordRow([
                    p.date,
                    p.rental,
                    label(p.method),
                    l.cash(p.amount),
                  ]),
            ],
          )
        else
          Records(
            ['Rental', 'Customer', 'Start', 'Due', 'Total', 'Balance'],
            [
              for (final r in rows)
                RecordRow([
                  r.id,
                  l.customer(r.customer).name,
                  r.start,
                  r.due,
                  l.cash(r.total(today())),
                  l.cash(l.balance(r, today())),
                ], open: () => rentalInfo(context, l, r)),
            ],
            key: ValueKey(tab),
          ),
      ],
    );
  }
}
