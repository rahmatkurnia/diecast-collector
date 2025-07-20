import '../entities/diecast_entity.dart';
import '../repositories/diecast_repository.dart';

class AddDiecast {
  final DiecastRepository repository;
  AddDiecast(this.repository);

  Future<int> call(DiecastEntity diecast) {
    return repository.addDiecast(diecast);
  }
}
