import '../entities/diecast_entity.dart';
import '../repositories/diecast_repository.dart';

class UpdateDiecast {
  final DiecastRepository repository;
  UpdateDiecast(this.repository);

  Future<int> call(DiecastEntity diecast) {
    return repository.updateDiecast(diecast);
  }
}
