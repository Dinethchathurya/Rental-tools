import 'package:hardware_rental/features/operations/domain/models.dart';
import 'package:hardware_rental/features/operations/domain/billing.dart';
import 'package:hardware_rental/features/operations/domain/workflows.dart';

Ledger seed(DateTime now) {
  const names = [
    'Power tools',
    'Hand tools',
    'Construction equipment',
    'Gardening equipment',
    'Cleaning equipment',
  ];
  const stock = [
    'Bosch Rotary hammer',
    'Makita Impact driver',
    'DeWalt Circular saw',
    'Stanley Angle grinder',
    'Bosch Jigsaw',
    'Stanley Torque wrench',
    'Irwin Pipe wrench',
    'Stanley Socket set',
    'Ingco Bolt cutter',
    'Husky Claw hammer',
    'Mikasa Plate compactor',
    'Belle Concrete mixer',
    'Makita Demolition hammer',
    'Ingco Tile cutter',
    'Bosch Laser level',
    'Honda Brush cutter',
    'Stihl Hedge trimmer',
    'Honda Lawn mower',
    'Stihl Chainsaw',
    'Makita Leaf blower',
    'Kärcher Pressure washer',
    'Kärcher Wet vacuum',
    'Nilfisk Floor scrubber',
    'Kärcher Steam cleaner',
    'Bosch Rotary hammer',
  ];
  const clients = [
    'Nimal Jayasekara',
    'Sanduni Perera',
    'Fazil Ameen',
    'Tharindu Silva',
    'Malini Fernando',
    'Kavitha Anand',
    'Isuru Bandara',
    'Dilan Rodrigo',
    'Anjali Dias',
    'Ravi Nadarajah',
    'Chamari Peiris',
    'Ayesha Farook',
  ];
  var l = Ledger(
    settings: const BusinessSettings(
      name: 'Kandy Tool Hire',
      contact: 'Kandy, Sri Lanka',
      currency: 'LKR',
      minimum: 1,
      dark: false,
      owner: User(name: 'Shop owner', email: 'owner@example.test'),
    ),
    categories: [
      for (final (i, n) in names.indexed) Category(id: 'C$i', name: n),
    ],
    tools: [
      for (final (i, n) in stock.indexed)
        Tool(
          id: 'T$i',
          code: reference('KH', i),
          name: n.substring(n.indexOf(' ') + 1),
          brand: n.split(' ').first,
          model: 'S${100 + i}',
          category: 'C${i == 24 ? 0 : i ~/ 5}',
          description: '${names[i == 24 ? 0 : i ~/ 5]} • rental unit',
          rate: (750 + 250 * (i % 7)) * 100,
          deposit: 200000,
          condition: Condition.good,
          status: Availability.available,
          notes: '',
        ),
    ],
    customers: [
      for (final (i, n) in clients.indexed)
        Customer(
          id: 'U$i',
          name: n,
          phone: '070000${1000 + i}',
          secondary: '',
          nic: '',
          address: ['Kandy', 'Matale', 'Gampola'][i % 3],
          notes: '',
          archived: false,
        ),
    ],
    rentals: [],
    payments: [],
    deposits: [],
    service: [],
  );
  for (var i = 0; i < 21; i++) {
    final closed = i < 12;
    final start = shift(now, closed ? -38 + i * 3 : -5);
    final due = closed ? shift(start, 2) : shift(now, i - 15);
    final tools = [l.tools[closed ? i + 10 : i - 12], if (i == 15) l.tools[9]];
    final r = Rental(
      id: reference('R', i),
      customer: l.customers[i % 12].id,
      start: start,
      due: due,
      minimum: 1,
      items: [
        for (final t in tools)
          RentalItem(
            tool: t.id,
            label: '${t.brand} ${t.name} · ${t.code}',
            rate: t.rate,
            returned: null,
            condition: null,
            damage: 0,
          ),
      ],
      discount: 0,
      notes: '',
      cancelled: false,
    );
    l = l.issue(
      r,
      100000,
      i == 0 ? 0 : tools.first.rate,
      Method.values[i % 3],
      start,
    );
    if (i == 0) {
      l = l.cancel(r, start);
    } else if (closed) {
      l = l
          .receive(r.id, {tools.first.id: Condition.good}, due, 0, 0, due)
          .settle(r.id, tools.first.rate, 0, 100000, Method.cash, due);
    } else if (i == 15) {
      l = l.settle(r.id, 50000, 0, 0, Method.card, now);
    }
  }
  for (var i = 0; i < 4; i++) {
    l = l.serviceTool(
      MaintenanceRecord(
        id: reference('M', i),
        tool: 'T${12 + i}',
        reason: [
          'Replace brushes',
          'Blade alignment',
          'Calibration',
          'Engine service',
        ][i],
        start: shift(now, -4),
        end: null,
        cost: 0,
      ),
      now,
    );
    if (i == 0) {
      l = l.serviceTool(
        l.service.first.copyWith(end: shift(now, -1), cost: 250000),
        now,
      );
    }
  }
  return l;
}
