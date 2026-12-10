/// ─── Données fictives : page Accueil ───────────────────────────────────────
class MockHomeData {
  MockHomeData._();

  /// Bandeau « Vendez en 3 étapes »
  static const String bannerTitle = "Vendez en 3 étapes";
  static const String bannerSubtitle = "Photos, prix, état";
  static const String bannerAction = "Publier";

  /// Nombre de colonnes de la grille produits
  static const int gridColumns = 2;

  /// Identifiants des produits mis en avant dans la section « Nouveautés »
  static const List<String> featuredProductIds = ["1", "2", "5", "6"];

  /// Compteur de notifications de la cloche
  static const int notificationsCount = 3;
}
