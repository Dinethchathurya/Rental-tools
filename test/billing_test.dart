import 'package:flutter_test/flutter_test.dart';
import 'package:hardware_rental/features/operations/data/seed.dart';
import 'package:hardware_rental/core/ui.dart';

void main() {
  final now = DateTime.utc(2026, 1, 2);
  final l = seed(now);
  final r = l.rentals.firstWhere((v) => v.items.length == 2);
  test('calendar duration and minimum', () {
    expect(duration(now, now), 1);
    expect(duration(shift(now, -3), now), 3);
    expect(duration(now, now, 2), 2);
    expect(parseMoney('0.29'), 29);
    expect(parseMoney('2.301'), isNull);
  });
  test('price, discount and overdue', () {
    final rates = r.items.map((i) => i.rate).sum;
    expect(r.base, rates * 5);
    expect(r.copyWith(discount: 500).total(shift(now, 2)), rates * 7 - 500);
    expect(r.late(shift(now, 2)), rates * 2);
  });
  test('partial payment, deposit and dashboard cash', () {
    final a = l.settle(r.id, 2000, 3000, 5000, Method.card, now);
    expect(a.held(r.id), 92000);
    expect(a.balance(r, now), l.balance(r, now) - 5000);
    expect(a.revenue(now, now), 55000);
    expect(
      () => a.settle(r.id, 0, 0, 92001, Method.cash, now),
      throwsFormatException,
    );
  });
  test('partial return, repair and availability', () {
    final x = r.items.first.tool, y = r.items.last.tool;
    final a = l.receive(r.id, {x: Condition.damaged}, now, 100, 0, now);
    expect(a.tool(x).status, Availability.maintenance);
    expect(a.tool(y).status, Availability.rented);
    expect(a.rental(r.id).open.length, 1);
    final b = a.receive(r.id, {y: Condition.good}, now, 0, 0, now);
    expect(b.tool(y).status, Availability.available);
    expect(b.rental(r.id).status(now), RentalStatus.completed);
    expect(b.balance(b.rental(r.id), now), greaterThan(0));
    expect(
      b.serviceTool(b.service.first.copyWith(end: now), now).tool(x).status,
      Availability.available,
    );
  });
  test('serialization and guards', () {
    expect(Ledger.fromJson(l.toJson()), l);
    expect(
      () => l.issue(r.copyWith(id: 'new'), 0, 0, Method.cash, now),
      throwsFormatException,
    );
    expect(
      () => l.saveCategory(l.categories.first, remove: true),
      throwsFormatException,
    );
  });
}
