import '../../domain/entities/diecast_entity.dart';

class DiecastModel extends DiecastEntity {
  DiecastModel({
    int? id,
    required String name,
    required String category,
    required String color,
    required String imagePath,
    required String notes,
  }) : super(
         id: id,
         name: name,
         category: category,
         color: color,
         imagePath: imagePath,
         notes: notes,
       );

  factory DiecastModel.fromMap(Map<String, dynamic> map) {
    return DiecastModel(
      id: map['id'],
      name: map['name'],
      category: map['category'],
      color: map['color'],
      imagePath: map['imagePath'],
      notes: map['notes'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'color': color,
      'imagePath': imagePath,
      'notes': notes,
    };
  }
}
