import 'package:hardware_rental/features/operations/domain/models.dart';
import 'package:hardware_rental/features/operations/domain/repositories.dart';
import 'package:hardware_rental/features/operations/data/mock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final _mock = Provider((ref) => MockRepository());
final repository = Provider<RentalRepository>((ref) => ref.watch(_mock));
final auth = Provider<AuthRepository>((ref) => ref.watch(_mock));
final ledger = AsyncNotifierProvider<Store, Ledger>(Store.new);

class Store extends AsyncNotifier<Ledger> {
  @override
  Future<Ledger> build() => ref.watch(repository).load();
  Future<void> save(Ledger previous, Ledger next) async {
    state = AsyncData(await ref.read(repository).commit(previous, next));
  }
}
