import 'package:freezed_annotation/freezed_annotation.dart';
part 'models.freezed.dart';
part 'models.g.dart';

enum Availability { available, rented, maintenance, inactive }

enum Condition { excellent, good, worn, damaged }

enum Method { cash, bankTransfer, card, other, deposit }

enum Movement { received, refunded, applied }

enum RentalStatus { active, overdue, completed, cancelled }

@freezed
abstract class User with _$User {
  const factory User({required String name, required String email}) = _User;
  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

@freezed
abstract class BusinessSettings with _$BusinessSettings {
  const factory BusinessSettings({
    required String name,
    required String contact,
    required String currency,
    required int minimum,
    required bool dark,
    required User owner,
  }) = _BusinessSettings;
  factory BusinessSettings.fromJson(Map<String, dynamic> json) =>
      _$BusinessSettingsFromJson(json);
}

@freezed
abstract class Category with _$Category {
  const factory Category({required String id, required String name}) =
      _Category;
  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);
}

@freezed
abstract class Tool with _$Tool {
  const factory Tool({
    required String id,
    required String code,
    required String name,
    required String category,
    required String description,
    required String brand,
    required String model,
    required int rate,
    required int deposit,
    required Condition condition,
    required Availability status,
    required String notes,
  }) = _Tool;
  factory Tool.fromJson(Map<String, dynamic> json) => _$ToolFromJson(json);
}

@freezed
abstract class Customer with _$Customer {
  const factory Customer({
    required String id,
    required String name,
    required String phone,
    required String secondary,
    required String nic,
    required String address,
    required String notes,
    required bool archived,
  }) = _Customer;
  factory Customer.fromJson(Map<String, dynamic> json) =>
      _$CustomerFromJson(json);
}

@freezed
abstract class RentalItem with _$RentalItem {
  const factory RentalItem({
    required String tool,
    required String label,
    required int rate,
    required DateTime? returned,
    required Condition? condition,
    required int damage,
  }) = _RentalItem;
  factory RentalItem.fromJson(Map<String, dynamic> json) =>
      _$RentalItemFromJson(json);
}

@freezed
abstract class Rental with _$Rental {
  const factory Rental({
    required String id,
    required String customer,
    required DateTime start,
    required DateTime due,
    required List<RentalItem> items,
    required int discount,
    required int minimum,
    required String notes,
    required bool cancelled,
  }) = _Rental;
  factory Rental.fromJson(Map<String, dynamic> json) => _$RentalFromJson(json);
}

@freezed
abstract class Payment with _$Payment {
  const factory Payment({
    required String id,
    required String rental,
    required DateTime date,
    required int amount,
    required Method method,
  }) = _Payment;
  factory Payment.fromJson(Map<String, dynamic> json) =>
      _$PaymentFromJson(json);
}

@freezed
abstract class DepositTransaction with _$DepositTransaction {
  const factory DepositTransaction({
    required String id,
    required String rental,
    required DateTime date,
    required int amount,
    required Movement kind,
    required Method method,
  }) = _DepositTransaction;
  factory DepositTransaction.fromJson(Map<String, dynamic> json) =>
      _$DepositTransactionFromJson(json);
}

@freezed
abstract class MaintenanceRecord with _$MaintenanceRecord {
  const factory MaintenanceRecord({
    required String id,
    required String tool,
    required String reason,
    required DateTime start,
    required DateTime? end,
    required int cost,
  }) = _MaintenanceRecord;
  factory MaintenanceRecord.fromJson(Map<String, dynamic> json) =>
      _$MaintenanceRecordFromJson(json);
}

@freezed
abstract class Ledger with _$Ledger {
  const factory Ledger({
    required BusinessSettings settings,
    required List<Category> categories,
    required List<Tool> tools,
    required List<Customer> customers,
    required List<Rental> rentals,
    required List<Payment> payments,
    required List<DepositTransaction> deposits,
    required List<MaintenanceRecord> service,
  }) = _Ledger;
  factory Ledger.fromJson(Map<String, dynamic> json) => _$LedgerFromJson(json);
}
