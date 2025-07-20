import '../repositories/diecast_repository.dart';

class DeleteDiecast {
  final DiecastRepository repository;
  DeleteDiecast(this.repository);

  Future<int> call(int id) {
    return repository.deleteDiecast(id);
  }
}
