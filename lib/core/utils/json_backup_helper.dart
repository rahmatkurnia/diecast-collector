import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../../features/diecast/data/models/diecast_model.dart';

class JsonBackupHelper {
  static Future<String> _getBackupPath() async {
    final dir = await getApplicationDocumentsDirectory();
    return '${dir.path}/diecast_backup.json';
  }

  static Future<File> exportToJson(List<DiecastModel> items) async {
    final path = await _getBackupPath();
    final file = File(path);
    final jsonString = jsonEncode(items.map((e) => e.toMap()).toList());
    return file.writeAsString(jsonString);
  }

  static Future<List<DiecastModel>> importFromJson(File file) async {
    final jsonString = await file.readAsString();
    final decoded = jsonDecode(jsonString);
    return (decoded as List)
        .map((e) => DiecastModel.fromMap(e as Map<String, dynamic>))
        .toList();
  }
}
