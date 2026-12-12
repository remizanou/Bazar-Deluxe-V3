import 'package:material_ui/material_ui.dart';

import '../../base/Consts/routes.dart';
import '../../base/Consts/strings.dart';
import '../../models/userModel.dart';

/// ─── Données fictives : page Compte (profil connecté) ──────────────────────
class MockAccountData {
  MockAccountData._();

  static const UserModel user = UserModel(
    id: "u1",
    name: "Moustaine Test",
    username: "@moustaine_test",
    email: "mousta@example.com",
    phone: "+22990123456",
    city: "Cadjahoun, Cotonou",
    website: "example.com/",
    category: "Mode",
    rating: 0,
    adsCount: 0,
    salesCount: 0,
    reviewCount: 0,
    followersCount: 0,
    followingCount: 0,
  );

  static const int unreadMessages = 2;

  /// Appareils / sessions de connexion (maquette « Sessions de connexion »)
  static const List<DeviceSession> sessions = [
    DeviceSession(
      id: "current",
      title: sessionsCurrentDevice,
      subtitle: sessionsCurrentDeviceSub,
      badge: sessionsActiveBadge,
      isActive: true,
      canRevoke: false,
    ),
    DeviceSession(
      id: "android",
      title: sessionsOtherDevice,
      subtitle: sessionsOtherDeviceSub,
      badge: sessionsExampleBadge,
      isActive: false,
      canRevoke: true,
    ),
  ];
}

/// Session / appareil connecté au compte.
class DeviceSession {
  final String id;
  final String title;
  final String subtitle;

  /// Pastille affichée à droite (« Active », « Exemple »)
  final String badge;

  /// Pastille mise en avant (vert) quand la session est active
  final bool isActive;

  /// Bouton « Révoquer » disponible (appareil distant)
  final bool canRevoke;

  const DeviceSession({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.badge,
    this.isActive = false,
    this.canRevoke = false,
  });
}

/// Entrée du menu du compte.
class AccountMenuItem {
  final String id;
  final String label;
  final IconData icon;
  final String? route;

  const AccountMenuItem({required this.id, required this.label, required this.icon, this.route});
}

/// Menus fictifs de la page Compte (route null = bientôt disponible).
const List<AccountMenuItem> accountMenu = [
  AccountMenuItem(id: "ads", label: "Mes annonces", icon: Icons.storefront_rounded),
  AccountMenuItem(id: "orders", label: "Commandes", icon: Icons.receipt_long_rounded, route: Routes.orders),
  AccountMenuItem(id: "favorites", label: "Favoris", icon: Icons.favorite_rounded),
  AccountMenuItem(id: "addresses", label: "Adresses de livraison", icon: Icons.location_on_rounded),
  AccountMenuItem(id: "payment", label: "Moyens de paiement", icon: Icons.credit_card_rounded),
  AccountMenuItem(id: "help", label: "Aide et support", icon: Icons.help_outline_rounded),
  AccountMenuItem(id: "settings", label: "Paramètres", icon: Icons.settings_rounded),
];

/// ─── État de connexion (prototype, en mémoire) ─────────────────────────────
/// L'onglet Compte affiche l'état visiteur tant que l'utilisateur n'est pas
/// connecté, puis « Mon profil » après connexion / inscription.
class MockSession {
  MockSession._();

  /// false = état visiteur, true = profil connecté
  static final ValueNotifier<bool> isLoggedIn = ValueNotifier<bool>(false);

  static void login() => isLoggedIn.value = true;

  static void logout() => isLoggedIn.value = false;
}
