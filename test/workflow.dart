import 'package:flutter_test/flutter_test.dart';
import 'package:hardware_rental/app/app.dart';
import 'package:hardware_rental/core/ui.dart';

Future<void> tap(WidgetTester t, Finder f) async {
  await t.ensureVisible(f.first);
  await t.pumpAndSettle();
  await t.tap(f.first);
  await t.pumpAndSettle();
}

Future<void> press(WidgetTester t, String s) => tap(t, find.text(s));
Future<void> login(WidgetTester t) async {
  await t.pumpWidget(const ProviderScope(child: RentalApp()));
  await t.pumpAndSettle();
  await t.enterText(find.byType(TextFormField).first, 'owner@example.test');
  await t.enterText(find.byType(TextFormField).last, 'rental123');
  await press(t, 'Sign in');
  expect(find.text('New rental'), findsOneWidget);
}

Future<void> fill(WidgetTester t, String k, String value) async {
  final field = find.byKey(ValueKey(k)).last;
  await t.ensureVisible(field);
  await t.enterText(field, value);
  await t.pumpAndSettle();
}

Future<void> workflow(WidgetTester t) async {
  await login(t);
  await press(t, 'New rental');
  await press(t, 'Register customer');
  await fill(t, 'Full name', 'Demo Builder');
  await fill(t, 'Primary phone', '0700000000');
  await press(t, 'Save');
  await tap(t, find.byType(CheckboxListTile));
  await press(t, 'Review rental');
  await press(t, 'Confirm');
  Ledger current() => ProviderScope.containerOf(
    t.element(find.byType(RentalApp)),
    listen: false,
  ).read(ledger).requireValue;
  final r = current().rentals.first;
  expect(current().customer(r.customer).name, 'Demo Builder');
  expect(current().tool(r.items.first.tool).status, Availability.rented);
  await tap(t, find.byIcon(Icons.receipt_long_outlined));
  await press(t, 'Return');
  await tap(t, find.byType(CheckboxListTile));
  await press(t, 'Review return');
  await press(t, 'Confirm');
  expect(current().rental(r.id).open, isEmpty);
  expect(current().tool(r.items.first.tool).status, Availability.available);
  if (find.byIcon(Icons.menu).evaluate().isNotEmpty) {
    await tap(t, find.byIcon(Icons.menu));
  }
  await tap(t, find.byIcon(Icons.account_balance_wallet_outlined));
  await press(t, 'Settle');
  await fill(t, 'Payment', (r.base / 100).toStringAsFixed(2));
  await press(t, 'Review payment');
  await press(t, 'Confirm');
  expect(current().balance(r, today()), 0);
}
