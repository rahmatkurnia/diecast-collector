import 'dart:io';
import 'package:flutter/material.dart';
import '../../domain/entities/diecast_entity.dart';
import '../../domain/usecases/add_diecast.dart';
import '../../domain/usecases/get_all_diecasts.dart';
import '../../domain/usecases/delete_diecast.dart';
import '../../domain/usecases/update_diecast.dart';
import '../../data/models/diecast_model.dart';
import '../../../../core/utils/json_backup_helper.dart';

class DiecastProvider with ChangeNotifier {
  final AddDiecast addUseCase;
  final GetAllDiecasts getAllUseCase;
  final DeleteDiecast deleteUseCase;
  final UpdateDiecast updateUseCase;

  DiecastProvider({
    required this.addUseCase,
    required this.getAllUseCase,
    required this.deleteUseCase,
    required this.updateUseCase,
  });

  List<DiecastEntity> _items = [];
  List<DiecastEntity> get items => _items;

  String _searchKeyword = '';
  String _selectedCategory = 'Semua';

  String get searchKeyword => _searchKeyword;
  String get selectedCategory => _selectedCategory;

  void setSearchKeyword(String keyword) {
    _searchKeyword = keyword;
    notifyListeners();
  }

  void setCategoryFilter(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  List<DiecastEntity> get filteredItems {
    return _items.where((item) {
      final matchKeyword = item.name.toLowerCase().contains(
        _searchKeyword.toLowerCase(),
      );
      final matchCategory =
          _selectedCategory == 'Semua' || item.category == _selectedCategory;
      return matchKeyword && matchCategory;
    }).toList();
  }

  Future<void> fetchItems() async {
    _items = await getAllUseCase();
    notifyListeners();
  }

  Future<void> addItem(DiecastEntity item) async {
    await addUseCase(item);
    await fetchItems();
  }

  Future<void> deleteItem(int id) async {
    await deleteUseCase(id);
    await fetchItems();
  }

  Future<void> updateItem(DiecastEntity item) async {
    await updateUseCase(item);
    await fetchItems();
  }

  Future<File> backupToJson() async {
    final items =
        _items
            .map(
              (e) => DiecastModel(
                id: e.id,
                name: e.name,
                category: e.category,
                color: e.color,
                imagePath: e.imagePath,
                notes: e.notes,
              ),
            )
            .toList();
    return await JsonBackupHelper.exportToJson(items);
  }

  Future<void> restoreFromJson(File file) async {
    final importedItems = await JsonBackupHelper.importFromJson(file);
    for (var item in importedItems) {
      await addUseCase(item);
    }
    await fetchItems();
  }
}
