import 'package:material_ui/material_ui.dart';

/// Modèle de catégorie d'annonces.
class CategoryModel {
  final String id;
  final String name;
  final IconData icon;
  final Color color;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json["id"].toString(),
      name: json["name"].toString(),
      icon: Icons.category_rounded,
      color: const Color(0xFF147D98),
    );
  }

  Map<String, dynamic> toJson() => {"id": id, "name": name};
}
