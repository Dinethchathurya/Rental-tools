import 'package:hardware_rental/features/operations/domain/models.dart';

abstract interface class RentalRepository {
  Future<Ledger> load();
  Future<Ledger> commit(Ledger previous, Ledger proposed);
}

abstract interface class AuthRepository {
  Future<bool> login(String email, String password);
  Future<void> logout();
}
