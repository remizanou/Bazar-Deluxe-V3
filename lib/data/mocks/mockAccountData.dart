import 'package:material_ui/material_ui.dart';

import '../../base/Consts/routes.dart';
import '../../models/userModel.dart';

/// ─── Données fictives : page Compte ────────────────────────────────────────
class MockAccountData {
  MockAccountData._();

  static const UserModel user = UserModel(
    id: "u1",
    name: "Koffi Amégan",
    phone: "+228 90 12 34 56",
    city: "Lomé, Tokoin",
    rating: 4.8,
    adsCount: 12,
    salesCount: 34,
    reviewCount: 27,
  );

  static const int unreadMessages = 2;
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
