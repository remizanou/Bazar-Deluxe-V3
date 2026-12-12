/// ─── Énumérations de l'application ─────────────────────────────────────────

/// Type d'article publié sur le marché.
///
/// Deux parcours distincts en fiche détail :
///  • [produit] — bien à vendre : stock, quantité, panier, livraison ;
///  • [service] — prestation : demande à envoyer, puis confirmation
///    du prestataire (voir pages ServiceRequestPage).
enum ArticleType {
  /// Bien matériel acheté directement (panier / livraison)
  produit("Produit"),

  /// Prestation de service demandée au prestataire
  service("Service");

  /// Libellé affiché (badges, résumés)
  final String label;

  const ArticleType(this.label);

  /// Reconstruit un type depuis sa représentation JSON (`"produit"` / `"service"`)
  static ArticleType fromName(String? name) {
    for (final type in ArticleType.values) {
      if (type.name == name) return type;
    }
    return ArticleType.produit;
  }
}

/// Méthode d'authentification (connexion, création de compte, récupération).
///
/// Deux parcours : numéro de téléphone (avec indicatif pays) ou adresse e-mail.
enum AuthMethod {
  /// Numéro de téléphone associé à un indicatif pays
  phone("Téléphone"),

  /// Adresse e-mail
  email("E-mail");

  /// Libellé affiché (sélecteur segmenté)
  final String label;

  const AuthMethod(this.label);

  /// Retrouve une méthode depuis son libellé affiché
  static AuthMethod fromLabel(String? label) {
    for (final method in AuthMethod.values) {
      if (method.label == label) return method;
    }
    return AuthMethod.phone;
  }
}
