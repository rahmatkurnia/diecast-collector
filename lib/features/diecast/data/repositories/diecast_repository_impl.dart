import '../../domain/entities/diecast_entity.dart';
import '../../domain/repositories/diecast_repository.dart';
import '../datasources/diecast_local_db.dart';
import '../models/diecast_model.dart';

class DiecastRepositoryImpl implements DiecastRepository {
  final DiecastLocalDataSource localDataSource;

  DiecastRepositoryImpl(this.localDataSource);

  @override
  Future<int> addDiecast(DiecastEntity diecast) {
    return localDataSource.insertItem(
      DiecastModel(
        id: diecast.id,
        name: diecast.name,
        category: diecast.category,
        color: diecast.color,
        imagePath: diecast.imagePath,
        notes: diecast.notes,
      ),
    );
  }

  @override
  Future<List<DiecastEntity>> getAllDiecasts() async {
    return await localDataSource.getAllItems();
  }

  @override
  Future<int> deleteDiecast(int id) {
    return localDataSource.deleteItem(id);
  }

  @override
  Future<int> updateDiecast(DiecastEntity diecast) {
    return localDataSource.updateItem(
      DiecastModel(
        id: diecast.id,
        name: diecast.name,
        category: diecast.category,
        color: diecast.color,
        imagePath: diecast.imagePath,
        notes: diecast.notes,
      ),
    );
  }
}
