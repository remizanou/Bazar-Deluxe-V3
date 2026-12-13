import 'package:material_ui/material_ui.dart';

/// ─── Modèle de notification ─────────────────────────────────────────────────
/// Notification affichée dans la page « Notifications » (maquette locale).
class NotificationModel {
  final String id;
  final NotificationCategory category;
  final String title;
  final String description;

  /// Libellé temporel affiché (« À l'instant », « Aujourd'hui », « Hier »...)
  final String timeLabel;

  /// false = non lue (point bleu à droite de la carte)
  final bool isRead;

  const NotificationModel({
    required this.id,
    required this.category,
    required this.title,
    required this.description,
    required this.timeLabel,
    this.isRead = false,
  });

  /// Ligne méta de la carte : « À l'instant · Paiements »
  String get meta => "$timeLabel · ${category.label}";

  NotificationModel copyWith({bool? isRead}) {
    return NotificationModel(
      id: id,
      category: category,
      title: title,
      description: description,
      timeLabel: timeLabel,
      isRead: isRead ?? this.isRead,
    );
  }
}

/// ─── Catégories de notification ─────────────────────────────────────────────
/// Chaque catégorie = un filtre de la page (icône + couleur de la pastille).
enum NotificationCategory {
  account("Compte", Icons.waving_hand_rounded, Color(0xFFF2A93B)),
  orders("Commandes", Icons.inventory_2_rounded, Color(0xFFB4652F)),
  payments("Paiements", Icons.credit_card_rounded, Color(0xFF147D98)),
  delivery("Livraison", Icons.local_shipping_rounded, Color(0xFFE4572E)),
  reservations("Réservations", Icons.event_rounded, Color(0xFF7C6BD6)),
  messages("Messages", Icons.chat_bubble_rounded, Color(0xFF8B7BD8)),
  reviews("Avis et questions", Icons.star_rounded, Color(0xFFF2A93B)),
  returns("Retours et rembursements", Icons.replay_rounded, Color(0xFF249AB8)),
  promotions("Promotions", Icons.local_offer_rounded, Color(0xFFF08A3C)),
  favorites("Favoris", Icons.favorite_rounded, Color(0xFFE4572E));

  /// Libellé du filtre et de la ligne méta
  final String label;

  final IconData icon;
  final Color color;

  const NotificationCategory(this.label, this.icon, this.color);

  /// Fond doux de la pastille icône (couleur à 12 % d'opacité)
  Color get softColor => color.withValues(alpha: 0.12);
}
