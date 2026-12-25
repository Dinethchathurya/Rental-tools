import 'package:flutter_test/flutter_test.dart';
import 'package:hardware_rental/core/ui.dart';
import 'package:hardware_rental/app/app.dart';

import 'workflow.dart';

void screen(WidgetTester t, double width) {
  t.view.devicePixelRatio = 1;
  t.view.physicalSize = Size(width, 900);
  addTearDown(t.view.reset);
}

void main() {
  testWidgets('Login validation', (t) async {
    await t.pumpWidget(const ProviderScope(child: RentalApp()));
    await t.pumpAndSettle();
    await press(t, 'Sign in');
    expect(find.text('Enter a valid email'), findsOneWidget);
  });
  for (final width in [375.0, 820.0, 1440.0]) {
    testWidgets('Dashboard, responsive navigation and tool management $width', (
      t,
    ) async {
      screen(t, width);
      await login(t);
      expect(
        find.byType(NavigationBar),
        width < 700 ? findsOneWidget : findsNothing,
      );
      expect(find.text('Revenue today'), findsOneWidget);
      await tap(t, find.byIcon(Icons.handyman_outlined));
      await press(t, 'Add tool');
      await press(t, 'Save');
      expect(find.text('Required'), findsWidgets);
      await press(t, 'Cancel');
      expect(t.takeException(), isNull);
    });
  }
  testWidgets('Customer registration, rental creation, return and payment', (
    t,
  ) async {
    screen(t, 1400);
    await workflow(t);
  });

  testWidgets('Mobile rental lifecycle and menu', (t) async {
    screen(t, 375);
    await workflow(t);
  });
  testWidgets('Reports, settings, theme and logout', (t) async {
    screen(t, 1280);
    await login(t);
    await tap(t, find.byIcon(Icons.bar_chart_rounded));
    await press(t, 'Today');
    await press(t, 'Tool utilisation');
    expect(find.text('Days used'), findsOneWidget);
    await tap(t, find.byIcon(Icons.build_outlined));
    await press(t, 'Start maintenance');
    await press(t, 'Cancel');
    await tap(t, find.byIcon(Icons.settings_outlined));
    await press(t, 'Dark theme');
    expect(
      Theme.of(t.element(find.text('Dark theme'))).brightness,
      Brightness.dark,
    );
    await press(t, 'Log out');
    expect(find.text('Sign in'), findsOneWidget);
  });
  testWidgets('Inventory creation and search', (t) async {
    screen(t, 1200);
    await login(t);
    await tap(t, find.byIcon(Icons.handyman_outlined));
    await press(t, 'Add tool');
    await fill(t, 'Inventory code', 'NEW-123');
    await fill(t, 'Tool name', 'Test unit');
    await fill(t, 'Brand', 'Trial');
    await fill(t, 'Model', 'XY');
    await fill(t, 'Daily rate', '234.67');
    await press(t, 'Save');
    await press(t, 'Confirm');
    await t.enterText(find.byType(TextField).first, 'NEW-123');
    await t.pumpAndSettle();
    expect(find.text('Trial Test unit'), findsOneWidget);
  });
}
