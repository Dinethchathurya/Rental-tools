import 'package:hardware_rental/features/operations/domain/models.dart';
import 'package:hardware_rental/features/operations/domain/repositories.dart';
import 'package:hardware_rental/features/operations/domain/billing.dart';
import 'package:hardware_rental/features/operations/data/seed.dart';

class MockRepository implements RentalRepository, AuthRepository {
  Ledger _current = seed(today());
  @override
  Future<Ledger> load() async => _current;
  @override
  Future<Ledger> commit(Ledger previous, Ledger proposed) async {
    if (!identical(previous, _current)) {
      throw const FormatException('Data changed. Reopen this form.');
    }
    return _current = proposed;
  }

  @override
  Future<bool> login(String email, String password) async =>
      email.toLowerCase() == _current.settings.owner.email.toLowerCase() &&
      password == 'rental123';
  @override
  Future<void> logout() async {}
}
