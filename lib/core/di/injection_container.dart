import 'package:get_it/get_it.dart';
import '../../features/diecast/data/datasources/diecast_local_db.dart';
import '../../features/diecast/data/repositories/diecast_repository_impl.dart';
import '../../features/diecast/domain/repositories/diecast_repository.dart';
import '../../features/diecast/domain/usecases/add_diecast.dart';
import '../../features/diecast/domain/usecases/get_all_diecasts.dart';
import '../../features/diecast/domain/usecases/delete_diecast.dart';
import '../../features/diecast/domain/usecases/update_diecast.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Data sources
  sl.registerLazySingleton<DiecastLocalDataSource>(
    () => DiecastLocalDataSource(),
  );

  // Repository
  sl.registerLazySingleton<DiecastRepository>(
    () => DiecastRepositoryImpl(sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => AddDiecast(sl()));
  sl.registerLazySingleton(() => GetAllDiecasts(sl()));
  sl.registerLazySingleton(() => DeleteDiecast(sl()));
  sl.registerLazySingleton(() => UpdateDiecast(sl()));
}
