import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/ContainerIconButtonWidget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Logo de marque « B » ──────────────────────────────────────────────────
/// Carré arrondi au dégradé de la marque (turquoise → bleu pétrole).
class BrandLogoWidget extends StatelessWidget {
  /// Côté du carré
  final double size;

  const BrandLogoWidget({super.key, this.size = 40});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: publishGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      child: Center(
        child: Text(
          "B",
          style: TextStyle(
            fontFamily: "Manrope",
            fontSize: size * 0.52,
            fontWeight: FontWeight.w800,
            color: whiteColor,
          ),
        ),
      ),
    );
  }
}

/// ─── En-tête de marque des pages d'authentification ────────────────────────
/// Bouton « retour » optionnel + logo + « Bazar Deluxe » + pastille optionnelle
/// (ex : « Espace sécurisé » sur l'écran de connexion).
///
/// Exemple :
///   BrandAuthHeaderWidget(showBack: true)
///   BrandAuthHeaderWidget(badge: authSecureBadge)
class BrandAuthHeaderWidget extends StatelessWidget {
  /// Affiche le bouton retour (pages secondaires)
  final bool showBack;

  /// Pastille affichée à droite (null = masquée)
  final String? badge;

  const BrandAuthHeaderWidget({super.key, this.showBack = false, this.badge});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (showBack) ...[
          ContainerIconButtonWidget(
            icon: Icons.chevron_left_rounded,
            color: textColor,
            backgroundColor: whiteColor,
            borderColor: borderColor,
            height: 42,
            width: 42,
            radius: 14,
            iconSize: 26,
            onTap: () => Navigator.of(context).pop(),
          ),
          const SizedBox(width: 10),
        ],
        const BrandLogoWidget(),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            appName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontFamily: "Manrope",
              fontSize: 17.5,
              fontWeight: FontWeight.w800,
              color: textColor,
            ),
          ),
        ),
        if (badge != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: primaryLightColor,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              badge!,
              style: const TextStyle(
                fontFamily: "Manrope",
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: primaryColor,
              ),
            ),
          ),
      ],
    );
  }
}
