import '../entities/diecast_entity.dart';

abstract class DiecastRepository {
  Future<int> addDiecast(DiecastEntity diecast);
  Future<List<DiecastEntity>> getAllDiecasts();
  Future<int> deleteDiecast(int id);
  Future<int> updateDiecast(DiecastEntity diecast);
}
