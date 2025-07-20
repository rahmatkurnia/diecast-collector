// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:diecast_collector/main.dart';
import 'package:diecast_collector/features/diecast/data/datasources/diecast_local_db.dart';
import 'package:diecast_collector/features/diecast/data/repositories/diecast_repository_impl.dart';
import 'package:diecast_collector/features/diecast/domain/usecases/add_diecast.dart';
import 'package:diecast_collector/features/diecast/domain/usecases/delete_diecast.dart';
import 'package:diecast_collector/features/diecast/domain/usecases/get_all_diecasts.dart';
import 'package:diecast_collector/features/diecast/domain/usecases/update_diecast.dart';
import 'package:diecast_collector/features/diecast/presentation/providers/diecast_provider.dart';
import 'package:diecast_collector/features/diecast/presentation/pages/home_page.dart';

void main() {
  testWidgets('Diecast Collector app smoke test', (WidgetTester tester) async {
    // Setup dependencies
    final localDataSource = DiecastLocalDataSource();
    final repository = DiecastRepositoryImpl(localDataSource);

    // Build our app and trigger a frame.
    await tester.pumpWidget(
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
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData.dark(),
          home: HomePage(),
        ),
      ),
    );

    // Verify that the app title is displayed
    expect(find.text('Diecast Collector'), findsOneWidget);

    // Verify that search bar is present
    expect(find.byType(TextField), findsOneWidget);

    // Verify that category filter dropdown is present
    expect(find.byType(DropdownButtonFormField<String>), findsOneWidget);

    // Verify that floating action button is present
    expect(find.byType(FloatingActionButton), findsOneWidget);
  });
}
