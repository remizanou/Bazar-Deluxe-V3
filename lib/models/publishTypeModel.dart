import 'package:material_ui/material_ui.dart';

/// Type d'annonce proposé à l'étape 1 de la page Publier.
/// Chaque type porte ses propres libellés, catégories et règles de formulaire.
class PublishTypeModel {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;

  /// Titre affiché dans l'AppBar pendant l'étape « Détails »
  final String headerTitle;

  /// Icône utilisée dans la fiche d'aperçu
  final IconData previewIcon;

  /// Le type accepte-t-il des photos ?
  final bool hasPhotos;

  /// Catégories propres au type (chips de l'étape « Détails »)
  final List<String> categories;

  /// Libellés et aides des champs du formulaire
  final String titleLabel;
  final String titleHint;
  final String priceLabel;
  final String priceHint;
  final String descriptionLabel;
  final String descriptionHint;

  /// Message du pied de page tant que le formulaire est incomplet
  final String missingHint;

  const PublishTypeModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.headerTitle,
    required this.previewIcon,
    required this.hasPhotos,
    required this.categories,
    required this.titleLabel,
    required this.titleHint,
    required this.priceLabel,
    required this.priceHint,
    required this.descriptionLabel,
    required this.descriptionHint,
    required this.missingHint,
  });
}
