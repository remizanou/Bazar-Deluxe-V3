import '../../base/Consts/strings.dart';

/// ─── Données fictives : authentification (onglet Profil) ───────────────────
/// Pays proposés par le sélecteur « Pays / indicatif » lors de la connexion,
/// de la création de compte et de la récupération de compte.
class MockAuthData {
  MockAuthData._();

  /// Pays et indicatifs proposés (Togo +228, Bénin +229)
  static const List<AuthCountry> countries = [
    AuthCountry(id: "tg", label: authCountryTogo, dialCode: "+228"),
    AuthCountry(id: "bj", label: authCountryBenin, dialCode: "+229"),
  ];

  /// Pays par défaut du sélecteur
  static AuthCountry get defaultCountry => countries.first;

  /// Retrouve un pays depuis son libellé affiché
  static AuthCountry countryByLabel(String label) {
    return countries.firstWhere(
      (country) => country.label == label,
      orElse: () => countries.first,
    );
  }
}

/// Pays d'authentification : libellé affiché et indicatif téléphonique.
class AuthCountry {
  final String id;
  final String label;
  final String dialCode;

  const AuthCountry({
    required this.id,
    required this.label,
    required this.dialCode,
  });
}
