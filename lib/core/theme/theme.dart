import 'package:hardware_rental/core/ui.dart';

const ink = Color(0xff12263a),
    mint = Color(0xff80edc7),
    teal = Color(0xff007660);
ThemeData rentalTheme(bool dark) {
  final colors =
      ColorScheme.fromSeed(
        seedColor: teal,
        brightness: dark ? Brightness.dark : Brightness.light,
      ).copyWith(
        primary: dark ? mint : teal,
        surface: dark ? const Color(0xff192938) : Colors.white,
      );
  final edge = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(16),
    side: BorderSide(color: colors.outlineVariant.withValues(alpha: .55)),
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: colors,
    scaffoldBackgroundColor: dark
        ? const Color(0xff101c28)
        : const Color(0xfff4f7fa),
    cardTheme: CardThemeData(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: colors.surface,
      shape: edge,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colors.surface,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: colors.outlineVariant),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(72, 48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    textTheme: const TextTheme(
      titleMedium: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
      headlineSmall: TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        letterSpacing: -.7,
      ),
    ),
  );
}
