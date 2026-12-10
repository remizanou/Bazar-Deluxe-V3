import 'package:material_ui/material_ui.dart';

import '../../base/Consts/strings.dart';
import '../../models/objectModel.dart';
import '../../models/publishTypeModel.dart';

/// ─── Données fictives : page Publier (annonce en 3 étapes) ─────────────────
class MockPublishData {
  MockPublishData._();

  /// Étapes du formulaire
  static const List<String> steps = [publishStep1, publishStep2, publishStep3];

  /// Types d'annonce proposés à la première étape.
  /// Les catégories et libellés reprennent les maquettes physique,
  /// numérique et service.
  static const List<PublishTypeModel> types = [
    PublishTypeModel(
      id: "physical",
      title: "Produit physique",
      subtitle: "Vêtements, électronique, maison...",
      icon: Icons.inventory_2_rounded,
      headerTitle: "Nouveau produit",
      previewIcon: Icons.inventory_2_outlined,
      hasPhotos: true,
      categories: [
        "Électronique",
        "Mode",
        "Maison",
        "Alimentation",
        "Services",
        "Autre",
      ],
      titleLabel: "Titre",
      titleHint: "Ex. Chargeur rapide 30W",
      priceLabel: "Prix (FCFA)",
      priceHint: "Ex. 8500",
      descriptionLabel: "Description",
      descriptionHint: "État, taille, garantie...",
      missingHint: publishMissingPhysical,
    ),
    PublishTypeModel(
      id: "digital",
      title: "Produit numérique",
      subtitle: "Livre, formation, fichier",
      icon: Icons.cloud_download_rounded,
      headerTitle: "Produit numérique",
      previewIcon: Icons.cloud_download_outlined,
      hasPhotos: false,
      categories: [
        "Livre numérique",
        "Formation",
        "Document",
        "Fichier à télécharger",
        "Autre",
      ],
      titleLabel: "Titre du contenu",
      titleHint: "Ex. Guide de la vente en ligne (PDF)",
      priceLabel: "Prix (FCFA)",
      priceHint: "Ex. 8500",
      descriptionLabel: "Description du contenu",
      descriptionHint: "Contenu, format du fichier (PDF, vidéo...), nombre de pages ou durée...",
      missingHint: publishMissingDigital,
    ),
    PublishTypeModel(
      id: "service",
      title: "Service",
      subtitle: "Réparation, formation, prestation",
      icon: Icons.handyman_rounded,
      headerTitle: "Nouveau service",
      previewIcon: Icons.handyman_outlined,
      hasPhotos: false,
      categories: [
        "Réparation",
        "Formation",
        "Beauté et bien-être",
        "Transport",
        "Autre",
      ],
      titleLabel: "Titre de la prestation",
      titleHint: "Ex. Réparation de téléphone à domicile",
      priceLabel: "Tarif (FCFA)",
      priceHint: "Ex. 8500",
      descriptionLabel: "Description de la prestation",
      descriptionHint:
          "Ce qui est inclus, zone d'intervention, disponibilités...",
      missingHint: publishMissingService,
    ),
  ];

  /// Retrouve un type par son identifiant (produit physique par défaut).
  static PublishTypeModel typeById(String? id) {
    return types.firstWhere((type) => type.id == id, orElse: () => types.first);
  }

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
  static const int maxPhotos = 5;
}
