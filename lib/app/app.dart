import 'package:hardware_rental/core/ui.dart';
import 'package:hardware_rental/app/router.dart';
import 'package:hardware_rental/core/theme/theme.dart';

class RentalApp extends ConsumerStatefulWidget {
  const RentalApp({super.key});
  @override
  ConsumerState<RentalApp> createState() => _RentalAppState();
}

class _RentalAppState extends ConsumerState<RentalApp> {
  final session = ValueNotifier(false);
  late final router = createRouter(session);
  @override
  void dispose() {
    router.dispose();
    session.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    debugShowCheckedModeBanner: false,
    title: 'Toolstead',
    theme: rentalTheme(false),
    darkTheme: rentalTheme(true),
    themeMode: (ref.watch(ledger).value?.settings.dark ?? false)
        ? ThemeMode.dark
        : ThemeMode.light,
    routerConfig: router,
  );
}
