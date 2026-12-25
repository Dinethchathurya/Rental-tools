import 'package:hardware_rental/core/ui.dart';
import 'package:hardware_rental/core/theme/theme.dart';
import 'package:hardware_rental/features/authentication/login.dart';
import 'package:hardware_rental/features/dashboard/dashboard.dart';
import 'package:hardware_rental/features/rentals/rentals.dart';
import 'package:hardware_rental/features/tools/tools.dart';
import 'package:hardware_rental/features/customers/customers.dart';
import 'package:hardware_rental/features/payments/payments.dart';
import 'package:hardware_rental/features/returns/returns.dart';
import 'package:hardware_rental/features/categories/categories.dart';
import 'package:hardware_rental/features/maintenance/maintenance.dart';
import 'package:hardware_rental/features/reports/reports.dart';
import 'package:hardware_rental/features/settings/settings.dart';

const modules = [
  ('Dashboard', Icons.space_dashboard_outlined),
  ('Rentals', Icons.receipt_long_outlined),
  ('Tools', Icons.handyman_outlined),
  ('Customers', Icons.people_outline),
  ('Returns', Icons.assignment_return_outlined),
  ('Payments', Icons.account_balance_wallet_outlined),
  ('Categories', Icons.category_outlined),
  ('Maintenance', Icons.build_outlined),
  ('Reports', Icons.bar_chart_rounded),
  ('Settings', Icons.settings_outlined),
];
String path(int i) => i == 0 ? '/' : '/${modules[i].$1.toLowerCase()}';
GoRouter createRouter(ValueNotifier<bool> session) => GoRouter(
  refreshListenable: session,
  redirect: (c, s) => !session.value
      ? (s.matchedLocation == '/login' ? null : '/login')
      : s.matchedLocation == '/login'
      ? '/'
      : null,
  routes: [
    GoRoute(path: '/login', builder: (_, _) => Login(session)),
    for (var i = 0; i < modules.length; i++)
      GoRoute(
        path: path(i),
        pageBuilder: (c, s) =>
            NoTransitionPage(key: s.pageKey, child: Workspace(i, session)),
      ),
  ],
);
final collapsed = NotifierProvider<Sidebar, bool>(Sidebar.new);

class Sidebar extends Notifier<bool> {
  @override
  bool build() => false;
  void toggle() => state = !state;
}

class Workspace extends ConsumerWidget {
  const Workspace(this.index, this.session, {super.key});
  final int index;
  final ValueNotifier<bool> session;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final width = MediaQuery.sizeOf(context).width;
    final mobile = width < 700, wide = width >= 1100 && !ref.watch(collapsed);
    final data = ref.watch(ledger);
    void navigate(int i) => context.go(path(i));
    Widget menu(bool expanded) => ListView(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      children: [
        if (!mobile) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (expanded)
                const Expanded(
                  child: Text(
                    '  Toolstead',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              IconButton(
                tooltip: width >= 1100 ? 'Toggle sidebar' : 'Dashboard',
                onPressed: width >= 1100
                    ? ref.read(collapsed.notifier).toggle
                    : () => navigate(0),
                icon: Icon(
                  expanded ? Icons.menu_open : Icons.handyman,
                  color: mint,
                ),
              ),
            ],
          ),
          gap,
        ],
        for (final (i, m) in modules.indexed)
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: Tooltip(
              message: m.$1,
              child: Material(
                color: i == index ? mint : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    if (mobile) Navigator.pop(context);
                    navigate(i);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 12,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(m.$2, color: index == i ? ink : Colors.white70),
                        if (expanded) ...[
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              m.$1,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: index == i ? ink : Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
    return Scaffold(
      bottomNavigationBar: mobile
          ? NavigationBar(
              selectedIndex: index.clamp(0, 4),
              height: 72,
              labelBehavior: width < 390
                  ? NavigationDestinationLabelBehavior.onlyShowSelected
                  : NavigationDestinationLabelBehavior.alwaysShow,
              onDestinationSelected: (i) {
                if (i < 4) {
                  navigate(i);
                } else {
                  showModalBottomSheet(
                    context: context,
                    backgroundColor: ink,
                    useSafeArea: true,
                    builder: (_) => menu(true),
                  );
                }
              },
              destinations: [
                for (final m in modules.take(4))
                  NavigationDestination(icon: Icon(m.$2), label: m.$1),
                const NavigationDestination(
                  icon: Icon(Icons.menu),
                  label: 'More',
                ),
              ],
            )
          : null,
      body: SafeArea(
        child: Row(
          children: [
            if (!mobile)
              Container(width: wide ? 224 : 76, color: ink, child: menu(wide)),
            Expanded(
              child: data.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(
                  child: action(
                    'Retry loading',
                    () => ref.invalidate(ledger),
                    Icons.refresh,
                  ),
                ),
                data: (l) {
                  final section = switch (index) {
                    0 => Dashboard(l),
                    1 => rentals(context, ref, l),
                    2 => tools(context, l),
                    3 => customers(context, ref, l),
                    4 => returns(context, l),
                    5 => payments(context, l),
                    6 => categories(context, ref, l),
                    7 => maintenance(context, l),
                    8 => Reports(l),
                    _ => settings(context, ref, l, session),
                  };
                  return Align(
                    alignment: Alignment.topCenter,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1500),
                      child: ListView(
                        key: PageStorageKey(index),
                        padding: EdgeInsets.all(mobile ? 16 : 28),
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      l.settings.name,
                                      style: TextStyle(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      modules[index].$1,
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineSmall,
                                    ),
                                  ],
                                ),
                              ),
                              if (index == 0)
                                action(
                                  'New rental',
                                  () => newRental(context, l),
                                ),
                              if (index != 0)
                                IconButton(
                                  tooltip: 'Profile',
                                  icon: const Icon(
                                    Icons.account_circle_outlined,
                                  ),
                                  onPressed: () => navigate(9),
                                ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          section,
                          gap,
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
