import '../../models/objectModel.dart';

/// ─── Données fictives : page Publier (annonce en 3 étapes) ─────────────────
class MockPublishData {
  MockPublishData._();

  /// Étapes du formulaire
  static const List<String> steps = ["1. Infos", "2. Prix", "3. Publication"];

  /// Catégories proposées (compatible DropDownWidget / ObjectModel)
  static final List<ObjectModel> categories = [
    ObjectModel(id: "1", name: "Électronique"),
    ObjectModel(id: "2", name: "Mode"),
    ObjectModel(id: "3", name: "Maison"),
    ObjectModel(id: "4", name: "Beauté"),
    ObjectModel(id: "5", name: "Sport"),
  ];

  /// État du produit
  static final List<ObjectModel> conditions = [
    ObjectModel(id: "1", name: "Neuf"),
    ObjectModel(id: "2", name: "Comme neuf"),
    ObjectModel(id: "3", name: "Très bon état"),
    ObjectModel(id: "4", name: "Bon état"),
    ObjectModel(id: "5", name: "État moyen"),
  ];

  /// Options de remise en main / livraison
  static final List<ObjectModel> deliveryOptions = [
    ObjectModel(id: "1", name: "Remise en main propre"),
    ObjectModel(id: "2", name: "Livraison locale"),
    ObjectModel(id: "3", name: "Livraison nationale"),
  ];

  /// Nombre de photos maximales
  static const int maxPhotos = 8;
}
