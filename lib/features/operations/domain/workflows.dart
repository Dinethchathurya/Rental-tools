import 'billing.dart';
import 'models.dart';

void check(bool ok, String message) {
  if (!ok) throw FormatException(message);
}

String reference(String prefix, int n) =>
    '$prefix-${(n + 1).toString().padLeft(4, '0')}';
List<T> upsert<T>(List<T> list, T value, bool Function(T) match) =>
    list.any(match)
    ? [
        for (final v in list)
          if (match(v)) value else v,
      ]
    : [value, ...list];

extension Workflows on Ledger {
  Ledger saveTool(Tool t) {
    check(
      !tools.any(
        (v) => v.id != t.id && v.code.toLowerCase() == t.code.toLowerCase(),
      ),
      'Inventory code already exists',
    );
    check(
      categories.any((v) => v.id == t.category) && t.rate > 0 && t.deposit >= 0,
      'Check category and rate',
    );
    return copyWith(tools: upsert(tools, t, (v) => v.id == t.id));
  }

  Ledger saveCustomer(Customer c) {
    check(
      !c.archived ||
          !rentals.any((r) => r.customer == c.id && r.open.isNotEmpty),
      'Return outstanding tools first',
    );
    return copyWith(customers: upsert(customers, c, (v) => v.id == c.id));
  }

  Ledger saveCategory(Category c, {bool remove = false}) {
    if (remove) {
      check(
        !tools.any((t) => t.category == c.id),
        'Reassign tools before deleting this category',
      );
      return copyWith(
        categories: categories.where((v) => v.id != c.id).toList(),
      );
    }
    check(
      !categories.any(
        (v) => v.id != c.id && v.name.toLowerCase() == c.name.toLowerCase(),
      ),
      'Category name already exists',
    );
    return copyWith(categories: upsert(categories, c, (v) => v.id == c.id));
  }

  Ledger replaceRental(Rental r) =>
      copyWith(rentals: upsert(rentals, r, (v) => v.id == r.id));
  Ledger issue(
    Rental r,
    int deposit,
    int payment,
    Method method,
    DateTime now,
  ) {
    check(
      !rentals.any((v) => v.id == r.id) && !customer(r.customer).archived,
      'Invalid customer or reference',
    );
    check(
      !r.due.isBefore(r.start) && !r.start.isAfter(now) && r.minimum >= 1,
      'Check rental dates',
    );
    check(
      r.items.isNotEmpty &&
          r.items.map((i) => i.tool).toSet().length == r.items.length,
      'Select distinct tools',
    );
    check(
      r.discount >= 0 && r.discount <= r.base && deposit >= 0,
      'Check deposit and discount',
    );
    var next = replaceRental(r);
    for (final i in r.items) {
      final t = next.tool(i.tool);
      check(
        t.status == Availability.available && i.rate > 0,
        'Select available tools with positive rates',
      );
      next = next.saveTool(t.copyWith(status: Availability.rented));
    }
    if (deposit > 0) {
      next = next.move(r.id, deposit, Movement.received, method, now);
    }
    return next.settle(r.id, payment, 0, 0, method, now);
  }

  Ledger move(
    String id,
    int amount,
    Movement kind,
    Method method,
    DateTime now,
  ) => copyWith(
    deposits: [
      DepositTransaction(
        id: reference('D', deposits.length),
        rental: id,
        date: now,
        amount: amount,
        kind: kind,
        method: method,
      ),
      ...deposits,
    ],
  );
  Ledger settle(
    String id,
    int payment,
    int apply,
    int refund,
    Method method,
    DateTime now,
  ) {
    check(
      payment >= 0 && apply >= 0 && refund >= 0 && apply + refund <= held(id),
      'Check payment and held deposit',
    );
    check(
      payment + apply <= balance(rental(id), now),
      'Payment exceeds outstanding balance',
    );
    var next = this;
    for (final (amount, kind) in [
      (apply, Movement.applied),
      (refund, Movement.refunded),
    ]) {
      if (amount > 0) next = next.move(id, amount, kind, method, now);
    }
    for (final (amount, source) in [
      (payment, method),
      (apply, Method.deposit),
    ]) {
      if (amount == 0) continue;
      next = next.copyWith(
        payments: [
          Payment(
            id: reference('P', next.payments.length),
            rental: id,
            date: now,
            amount: amount,
            method: source,
          ),
          ...next.payments,
        ],
      );
    }
    return next;
  }

  Ledger cancel(Rental r, DateTime now) {
    check(
      r.open.length == r.items.length && paid(r.id) == 0,
      'Only unpaid rentals without returns can be cancelled',
    );
    var next = settle(
      r.id,
      0,
      0,
      held(r.id),
      Method.cash,
      now,
    ).replaceRental(r.copyWith(cancelled: true));
    for (final i in r.items) {
      next = next.saveTool(
        tool(i.tool).copyWith(status: Availability.available),
      );
    }
    return next;
  }

  Ledger serviceTool(MaintenanceRecord m, DateTime now) {
    final t = tool(m.tool);
    final done = m.end != null;
    check(!m.start.isAfter(now) && m.cost >= 0, 'Check date and cost');
    check(
      done
          ? t.status == Availability.maintenance &&
                service.any((v) => v.id == m.id && v.end == null) &&
                !m.end!.isBefore(m.start) &&
                !m.end!.isAfter(now)
          : t.status == Availability.available,
      'Check service status and dates',
    );
    return saveTool(
      t.copyWith(
        status: done ? Availability.available : Availability.maintenance,
        condition: done ? Condition.good : t.condition,
      ),
    ).copyWith(service: upsert(service, m, (v) => v.id == m.id));
  }

  Ledger receive(
    String id,
    Map<String, Condition> selected,
    DateTime actual,
    int damage,
    int discount,
    DateTime now,
  ) {
    final r = rental(id);
    check(
      selected.isNotEmpty &&
          selected.keys.every((k) => r.open.any((i) => i.tool == k)),
      'Select outstanding tools',
    );
    check(
      !actual.isBefore(r.start) && !actual.isAfter(now),
      'Return must fall between issue and today',
    );
    check(damage >= 0 && discount >= 0, 'Amounts cannot be negative');
    final updated = r.copyWith(
      discount: r.discount + discount,
      items: [
        for (final i in r.items)
          if (selected.containsKey(i.tool))
            i.copyWith(
              returned: actual,
              condition: selected[i.tool],
              damage: i.tool == selected.keys.first ? damage : 0,
            )
          else
            i,
      ],
    );
    check(
      updated.total(now) >= paid(id),
      'Discount or backdating would create an overpayment',
    );
    var next = replaceRental(updated);
    for (final e in selected.entries) {
      next = next.saveTool(
        tool(e.key)
            .copyWith(condition: e.value, status: Availability.available),
      );
      if (e.value == Condition.damaged) {
        next = next.serviceTool(
          MaintenanceRecord(
            id: reference('M', next.service.length),
            tool: e.key,
            reason: 'Damage on return • $id',
            start: actual,
            end: null,
            cost: 0,
          ),
          now,
        );
      }
    }
    return next;
  }
}
