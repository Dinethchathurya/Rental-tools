import 'dart:math';

import 'package:intl/intl.dart';

import 'models.dart';

DateTime day(DateTime d) => DateTime.utc(d.year, d.month, d.day);
DateTime today() =>
    day(DateTime.now().toUtc().add(const Duration(hours: 5, minutes: 30)));
DateTime shift(DateTime d, int days) => day(d).add(Duration(days: days));
int duration(DateTime start, DateTime end, [int minimum = 1]) =>
    max(minimum, day(end).difference(day(start)).inDays);
String date(DateTime d) => DateFormat('dd MMM yyyy').format(d);
String money(int n, [String currency = 'LKR']) =>
    '$currency ${NumberFormat('#,##0.00', 'en_US').format(n / 100)}';
int? parseMoney(String s) {
  if (!RegExp(r'^\d{1,9}(\.\d{1,2})?$').hasMatch(s)) return null;
  final parts = s.split('.');
  return int.parse(parts.first) * 100 +
      (parts.length == 1 ? 0 : int.parse(parts.last.padRight(2, '0')));
}

extension Totals on Iterable<int> {
  int get sum => fold(0, (a, b) => a + b);
}

extension Charges on Rental {
  Iterable<RentalItem> get open =>
      items.where((i) => i.returned == null && !cancelled);
  RentalStatus status(DateTime now) => cancelled
      ? RentalStatus.cancelled
      : open.isEmpty
      ? RentalStatus.completed
      : due.isBefore(day(now))
      ? RentalStatus.overdue
      : RentalStatus.active;
  int get days => duration(start, due, minimum);
  int get base => cancelled ? 0 : items.map((i) => i.rate * days).sum;
  int late(DateTime now) => cancelled
      ? 0
      : items
            .map(
              (i) => i.rate * (duration(start, i.returned ?? now, days) - days),
            )
            .sum;
  int get damage => items.map((i) => i.damage).sum;
  int total(DateTime now) =>
      cancelled ? 0 : base + late(now) + damage - discount;
}

extension Accounts on Ledger {
  Tool tool(String id) => tools.firstWhere((t) => t.id == id);
  Customer customer(String id) => customers.firstWhere((c) => c.id == id);
  Rental rental(String id) => rentals.firstWhere((r) => r.id == id);
  int held(String id) => deposits
      .where((d) => d.rental == id)
      .map((d) => d.kind == Movement.received ? d.amount : -d.amount)
      .sum;
  int paid(String id) =>
      payments.where((p) => p.rental == id).map((p) => p.amount).sum;
  int balance(Rental r, DateTime now) => r.total(now) - paid(r.id);
  int revenue(DateTime from, DateTime to) => payments
      .where((p) => !p.date.isBefore(from) && !p.date.isAfter(to))
      .map((p) => p.amount)
      .sum;
  String cash(int n) => money(n, settings.currency);
}
