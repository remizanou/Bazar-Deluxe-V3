import 'package:material_ui/material_ui.dart';

import '../../models/categoryModel.dart';

/// ─── Données fictives : catégories ─────────────────────────────────────────
class MockCategories {
  MockCategories._();

  /// "Tout" est une pseudo-catégorie (filtre par défaut de l'accueil)
  static const CategoryModel all = CategoryModel(
    id: "0",
    name: "Tout",
    icon: Icons.grid_view_rounded,
    color: Color(0xFF147D98),
  );

  static const List<CategoryModel> list = [
    CategoryModel(id: "1", name: "Électronique", icon: Icons.devices_other_rounded, color: Color(0xFF249AB8)),
    CategoryModel(id: "2", name: "Mode", icon: Icons.checkroom_rounded, color: Color(0xFF147D98)),
    CategoryModel(id: "3", name: "Maison", icon: Icons.chair_rounded, color: Color(0xFFF2A93B)),
    CategoryModel(id: "4", name: "Beauté", icon: Icons.spa_rounded, color: Color(0xFF2E9E6B)),
    CategoryModel(id: "5", name: "Sport", icon: Icons.fitness_center_rounded, color: Color(0xFF19232D)),
    CategoryModel(id: "6", name: "Réparation", icon: Icons.handyman_rounded, color: Color(0xFF147D98)),
    CategoryModel(id: "7", name: "Formation", icon: Icons.school_rounded, color: Color(0xFFF2A93B)),
  ];

  /// Liste utilisée par les chips de l'accueil et de la recherche
  static List<CategoryModel> get withAll => [all, ...list];

  /// Retourne la catégorie par son nom (placeholder des photos, filtres...)
  static CategoryModel byName(String name) {
    for (final category in list) {
      if (category.name.toLowerCase() == name.toLowerCase()) return category;
    }
    return all;
  }
}
