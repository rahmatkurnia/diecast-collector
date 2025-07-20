import '../entities/diecast_entity.dart';
import '../repositories/diecast_repository.dart';

class GetAllDiecasts {
  final DiecastRepository repository;
  GetAllDiecasts(this.repository);

  Future<List<DiecastEntity>> call() {
    return repository.getAllDiecasts();
  }
}
