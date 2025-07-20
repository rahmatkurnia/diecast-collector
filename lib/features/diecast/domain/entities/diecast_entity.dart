class DiecastEntity {
  final int? id;
  final String name;
  final String category;
  final String color; // HEX code
  final String imagePath;
  final String notes;

  DiecastEntity({
    this.id,
    required this.name,
    required this.category,
    required this.color,
    required this.imagePath,
    required this.notes,
  });
}
