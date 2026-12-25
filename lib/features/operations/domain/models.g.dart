// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_User _$UserFromJson(Map<String, dynamic> json) =>
    _User(name: json['name'] as String, email: json['email'] as String);

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
  'name': instance.name,
  'email': instance.email,
};

_BusinessSettings _$BusinessSettingsFromJson(Map<String, dynamic> json) =>
    _BusinessSettings(
      name: json['name'] as String,
      contact: json['contact'] as String,
      currency: json['currency'] as String,
      minimum: (json['minimum'] as num).toInt(),
      dark: json['dark'] as bool,
      owner: User.fromJson(json['owner'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BusinessSettingsToJson(_BusinessSettings instance) =>
    <String, dynamic>{
      'name': instance.name,
      'contact': instance.contact,
      'currency': instance.currency,
      'minimum': instance.minimum,
      'dark': instance.dark,
      'owner': instance.owner.toJson(),
    };

_Category _$CategoryFromJson(Map<String, dynamic> json) =>
    _Category(id: json['id'] as String, name: json['name'] as String);

Map<String, dynamic> _$CategoryToJson(_Category instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};

_Tool _$ToolFromJson(Map<String, dynamic> json) => _Tool(
  id: json['id'] as String,
  code: json['code'] as String,
  name: json['name'] as String,
  category: json['category'] as String,
  description: json['description'] as String,
  brand: json['brand'] as String,
  model: json['model'] as String,
  rate: (json['rate'] as num).toInt(),
  deposit: (json['deposit'] as num).toInt(),
  condition: $enumDecode(_$ConditionEnumMap, json['condition']),
  status: $enumDecode(_$AvailabilityEnumMap, json['status']),
  notes: json['notes'] as String,
);

Map<String, dynamic> _$ToolToJson(_Tool instance) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'name': instance.name,
  'category': instance.category,
  'description': instance.description,
  'brand': instance.brand,
  'model': instance.model,
  'rate': instance.rate,
  'deposit': instance.deposit,
  'condition': _$ConditionEnumMap[instance.condition]!,
  'status': _$AvailabilityEnumMap[instance.status]!,
  'notes': instance.notes,
};

const _$ConditionEnumMap = {
  Condition.excellent: 'excellent',
  Condition.good: 'good',
  Condition.worn: 'worn',
  Condition.damaged: 'damaged',
};

const _$AvailabilityEnumMap = {
  Availability.available: 'available',
  Availability.rented: 'rented',
  Availability.maintenance: 'maintenance',
  Availability.inactive: 'inactive',
};

_Customer _$CustomerFromJson(Map<String, dynamic> json) => _Customer(
  id: json['id'] as String,
  name: json['name'] as String,
  phone: json['phone'] as String,
  secondary: json['secondary'] as String,
  nic: json['nic'] as String,
  address: json['address'] as String,
  notes: json['notes'] as String,
  archived: json['archived'] as bool,
);

Map<String, dynamic> _$CustomerToJson(_Customer instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'phone': instance.phone,
  'secondary': instance.secondary,
  'nic': instance.nic,
  'address': instance.address,
  'notes': instance.notes,
  'archived': instance.archived,
};

_RentalItem _$RentalItemFromJson(Map<String, dynamic> json) => _RentalItem(
  tool: json['tool'] as String,
  label: json['label'] as String,
  rate: (json['rate'] as num).toInt(),
  returned: json['returned'] == null
      ? null
      : DateTime.parse(json['returned'] as String),
  condition: $enumDecodeNullable(_$ConditionEnumMap, json['condition']),
  damage: (json['damage'] as num).toInt(),
);

Map<String, dynamic> _$RentalItemToJson(_RentalItem instance) =>
    <String, dynamic>{
      'tool': instance.tool,
      'label': instance.label,
      'rate': instance.rate,
      'returned': instance.returned?.toIso8601String(),
      'condition': _$ConditionEnumMap[instance.condition],
      'damage': instance.damage,
    };

_Rental _$RentalFromJson(Map<String, dynamic> json) => _Rental(
  id: json['id'] as String,
  customer: json['customer'] as String,
  start: DateTime.parse(json['start'] as String),
  due: DateTime.parse(json['due'] as String),
  items: (json['items'] as List<dynamic>)
      .map((e) => RentalItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  discount: (json['discount'] as num).toInt(),
  minimum: (json['minimum'] as num).toInt(),
  notes: json['notes'] as String,
  cancelled: json['cancelled'] as bool,
);

Map<String, dynamic> _$RentalToJson(_Rental instance) => <String, dynamic>{
  'id': instance.id,
  'customer': instance.customer,
  'start': instance.start.toIso8601String(),
  'due': instance.due.toIso8601String(),
  'items': instance.items.map((e) => e.toJson()).toList(),
  'discount': instance.discount,
  'minimum': instance.minimum,
  'notes': instance.notes,
  'cancelled': instance.cancelled,
};

_Payment _$PaymentFromJson(Map<String, dynamic> json) => _Payment(
  id: json['id'] as String,
  rental: json['rental'] as String,
  date: DateTime.parse(json['date'] as String),
  amount: (json['amount'] as num).toInt(),
  method: $enumDecode(_$MethodEnumMap, json['method']),
);

Map<String, dynamic> _$PaymentToJson(_Payment instance) => <String, dynamic>{
  'id': instance.id,
  'rental': instance.rental,
  'date': instance.date.toIso8601String(),
  'amount': instance.amount,
  'method': _$MethodEnumMap[instance.method]!,
};

const _$MethodEnumMap = {
  Method.cash: 'cash',
  Method.bankTransfer: 'bankTransfer',
  Method.card: 'card',
  Method.other: 'other',
  Method.deposit: 'deposit',
};

_DepositTransaction _$DepositTransactionFromJson(Map<String, dynamic> json) =>
    _DepositTransaction(
      id: json['id'] as String,
      rental: json['rental'] as String,
      date: DateTime.parse(json['date'] as String),
      amount: (json['amount'] as num).toInt(),
      kind: $enumDecode(_$MovementEnumMap, json['kind']),
      method: $enumDecode(_$MethodEnumMap, json['method']),
    );

Map<String, dynamic> _$DepositTransactionToJson(_DepositTransaction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'rental': instance.rental,
      'date': instance.date.toIso8601String(),
      'amount': instance.amount,
      'kind': _$MovementEnumMap[instance.kind]!,
      'method': _$MethodEnumMap[instance.method]!,
    };

const _$MovementEnumMap = {
  Movement.received: 'received',
  Movement.refunded: 'refunded',
  Movement.applied: 'applied',
};

_MaintenanceRecord _$MaintenanceRecordFromJson(Map<String, dynamic> json) =>
    _MaintenanceRecord(
      id: json['id'] as String,
      tool: json['tool'] as String,
      reason: json['reason'] as String,
      start: DateTime.parse(json['start'] as String),
      end: json['end'] == null ? null : DateTime.parse(json['end'] as String),
      cost: (json['cost'] as num).toInt(),
    );

Map<String, dynamic> _$MaintenanceRecordToJson(_MaintenanceRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tool': instance.tool,
      'reason': instance.reason,
      'start': instance.start.toIso8601String(),
      'end': instance.end?.toIso8601String(),
      'cost': instance.cost,
    };

_Ledger _$LedgerFromJson(Map<String, dynamic> json) => _Ledger(
  settings: BusinessSettings.fromJson(json['settings'] as Map<String, dynamic>),
  categories: (json['categories'] as List<dynamic>)
      .map((e) => Category.fromJson(e as Map<String, dynamic>))
      .toList(),
  tools: (json['tools'] as List<dynamic>)
      .map((e) => Tool.fromJson(e as Map<String, dynamic>))
      .toList(),
  customers: (json['customers'] as List<dynamic>)
      .map((e) => Customer.fromJson(e as Map<String, dynamic>))
      .toList(),
  rentals: (json['rentals'] as List<dynamic>)
      .map((e) => Rental.fromJson(e as Map<String, dynamic>))
      .toList(),
  payments: (json['payments'] as List<dynamic>)
      .map((e) => Payment.fromJson(e as Map<String, dynamic>))
      .toList(),
  deposits: (json['deposits'] as List<dynamic>)
      .map((e) => DepositTransaction.fromJson(e as Map<String, dynamic>))
      .toList(),
  service: (json['service'] as List<dynamic>)
      .map((e) => MaintenanceRecord.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$LedgerToJson(_Ledger instance) => <String, dynamic>{
  'settings': instance.settings.toJson(),
  'categories': instance.categories.map((e) => e.toJson()).toList(),
  'tools': instance.tools.map((e) => e.toJson()).toList(),
  'customers': instance.customers.map((e) => e.toJson()).toList(),
  'rentals': instance.rentals.map((e) => e.toJson()).toList(),
  'payments': instance.payments.map((e) => e.toJson()).toList(),
  'deposits': instance.deposits.map((e) => e.toJson()).toList(),
  'service': instance.service.map((e) => e.toJson()).toList(),
};
