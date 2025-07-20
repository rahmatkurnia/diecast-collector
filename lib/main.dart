import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/diecast/data/datasources/diecast_local_db.dart';
import 'features/diecast/data/repositories/diecast_repository_impl.dart';
import 'features/diecast/domain/usecases/add_diecast.dart';
import 'features/diecast/domain/usecases/delete_diecast.dart';
import 'features/diecast/domain/usecases/get_all_diecasts.dart';
import 'features/diecast/domain/usecases/update_diecast.dart';
import 'features/diecast/presentation/pages/home_page.dart';
import 'features/diecast/presentation/providers/diecast_provider.dart';

void main() {
  final localDataSource = DiecastLocalDataSource();
  final repository = DiecastRepositoryImpl(localDataSource);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create:
              (_) => DiecastProvider(
                addUseCase: AddDiecast(repository),
                getAllUseCase: GetAllDiecasts(repository),
                deleteUseCase: DeleteDiecast(repository),
                updateUseCase: UpdateDiecast(repository),
              ),
        ),
      ],
      child: DiecastCollectorApp(),
    ),
  );
}

class DiecastCollectorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Diecast Collector',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E88E5),
          brightness: Brightness.light,
        ),
        appBarTheme: AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        cardTheme: CardTheme(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 2,
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey[300]!),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: const Color(0xFF1E88E5), width: 2),
          ),
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      home: HomePage(),
    );
  }
}
