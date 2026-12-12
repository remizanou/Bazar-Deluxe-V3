import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../base/Consts/colors.dart';

/// ─── Barre de notification (confirmation) ──────────────────────────────────
/// Barre sombre pleine largeur utilisée pour confirmer une action.
/// Maquettes : « Profil mis à jour », « Photo de profil mise à jour ».
///
/// Exemple :
///   NotificationBarWidget(message: profileUpdatedToast)
class NotificationBarWidget extends StatelessWidget {
  /// Texte de la notification
  final String message;

  /// Icône affichée à gauche
  final IconData icon;

  const NotificationBarWidget({
    super.key,
    required this.message,
    this.icon = Icons.check_circle_rounded,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: darkColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: whiteColor),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: "Manrope",
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: whiteColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
