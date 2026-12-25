import 'package:hardware_rental/core/ui.dart';
import 'package:hardware_rental/core/theme/theme.dart';
import 'package:hardware_rental/features/rentals/rentals.dart';
import 'package:hardware_rental/features/returns/returns.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';

class RevenueChart extends StatelessWidget {
  const RevenueChart(this.l, this.start, this.end, {super.key});
  final Ledger l;
  final DateTime start, end;
  @override
  Widget build(BuildContext context) {
    final days = end.difference(start).inDays + 1;
    final step = (days / 7).ceil();
    final points = [for (int i = 0; i < days; i += step) shift(start, i)];
    final values = [
      for (final d in points)
        l.revenue(
              d,
              shift(d, step - 1).isAfter(end) ? end : shift(d, step - 1),
            ) /
            100,
    ];
    final max = values.fold<double>(0, (a, b) => a > b ? a : b);
    final color = Theme.of(context).colorScheme.primary;
    const hidden = AxisTitles(sideTitles: SideTitles(showTitles: false));
    return Panel([
      Text(
        '${l.cash(l.revenue(start, end))}  •  ${step == 1 ? 'Daily' : '$step-day'} totals',
      ),
      gap,
      SizedBox(
        height: 190,
        child: BarChart(
          BarChartData(
            maxY: max == 0 ? 100 : max * 1.2,
            minY: 0,
            borderData: FlBorderData(show: false),
            gridData: const FlGridData(drawVerticalLine: false),
            titlesData: FlTitlesData(
              topTitles: hidden,
              rightTitles: hidden,
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 44,
                  getTitlesWidget: (v, m) => Text(
                    NumberFormat.compact().format(v),
                    style: const TextStyle(fontSize: 10),
                  ),
                ),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 26,
                  getTitlesWidget: (v, m) => Padding(
                    padding: const EdgeInsets.only(top: 7),
                    child: Text(
                      DateFormat(days == 7 ? 'EEE' : 'd/M')
                          .format(points[v.toInt()]),
                      style: const TextStyle(fontSize: 10),
                    ),
                  ),
                ),
              ),
            ),
            barGroups: [
              for (final (i, v) in values.indexed)
                BarChartGroupData(
                  x: i,
                  barRods: [
                    BarChartRodData(
                      toY: v,
                      color: i == values.length - 1
                          ? color
                          : color.withValues(alpha: .6),
                      width: 18,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(5),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    ], title: 'Revenue');
  }
}

class Dashboard extends StatelessWidget {
  const Dashboard(this.l, {super.key});
  final Ledger l;
  @override
  Widget build(BuildContext context) {
    final now = today();
    final active = l.rentals.where((r) => r.open.isNotEmpty).toList()
      ..sort((a, b) => a.due.compareTo(b.due));
    final late = active.where((r) => r.due.isBefore(now));
    final recent = l.payments.toList()
      ..sort((a, b) => b.date.compareTo(a.date));
    Widget queue(String title, Iterable<Rental> list) => Panel([
      if (list.isEmpty) empty('No returns in this group'),
      for (final r in list.take(5))
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l.customer(r.customer).name),
          subtitle: Text('${r.id} · ${date(r.due)}'),
          trailing: badge(timing(r)),
          onTap: () => rentalInfo(context, l, r),
        ),
    ], title: title);
    final stats = [
      ('Total tools', l.tools.length, Icons.inventory_2_outlined),
      for (final a in [
        Availability.available,
        Availability.rented,
        Availability.maintenance,
      ])
        (
          label(a),
          l.tools.where((t) => t.status == a).length,
          switch (a) {
            Availability.available => Icons.check_circle_outline,
            Availability.rented => Icons.outbound_outlined,
            _ => Icons.construction_outlined,
          },
        ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: ink,
            borderRadius: BorderRadius.circular(20),
          ),
          child: DefaultTextStyle(
            style: const TextStyle(color: Colors.white, fontSize: 14),
            child: FlowGrid(
              [
                for (final m in [
                  ('Revenue today', l.revenue(now, now)),
                  (
                    'This month',
                    l.revenue(DateTime.utc(now.year, now.month), now),
                  ),
                  ('Outstanding', l.rentals.map((r) => l.balance(r, now)).sum),
                ])
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(m.$1, style: const TextStyle(color: mint)),
                      const SizedBox(height: 6),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          l.cash(m.$2),
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
              min: 225,
              max: 3,
            ),
          ),
        ),
        gap,
        FlowGrid(
          [
            for (final s in stats)
              Panel([
                Row(
                  children: [
                    Icon(s.$3, color: Theme.of(context).colorScheme.primary),
                    const Spacer(),
                    Text(
                      '${s.$2}',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(s.$1),
              ]),
          ],
          min: 135,
          max: 4,
        ),
        gap,
        FlowGrid([
          RevenueChart(l, shift(now, -6), now),
          Panel([
            pair('Active rentals', '${active.length}'),
            pair('Due today', '${active.where((r) => r.due == now).length}'),
            pair('Overdue', '${late.length}'),
            pair(
              'Completed',
              '${l.rentals.where((r) => r.status(now) == RentalStatus.completed).length}',
            ),
            gap,
            OutlinedButton(
              onPressed: () => context.go('/returns'),
              child: const Text('Manage returns'),
            ),
          ], title: 'Rental activity'),
        ]),
        gap,
        FlowGrid([
          queue('Upcoming returns', active.where((r) => !r.due.isBefore(now))),
          queue('Overdue rentals', late),
        ]),
        gap,
        Panel([
          if (recent.isEmpty) empty(),
          for (final p in recent.take(6))
            pair(
              '${p.rental} · ${label(p.method)} · ${date(p.date)}',
              l.cash(p.amount),
            ),
        ], title: 'Recent transactions'),
      ],
    );
  }
}
