import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../base/Consts/colors.dart';

// ─── Palette des options sélectionnables (livraison / paiement) ──────────────
const Color _optionBorder = Color(0xFFE1E6EA);
const Color _optionText = Color(0xFF202833);
const Color _optionSecondary = Color(0xFF74808A);
const Color _optionPrimary = Color(0xFF16849A);
const Color _optionRadioOff = Color(0xFFC9D4DC);

/// ─── Carte d'option sélectionnable ─────────────────────────────────────────
/// Carte arrondie à icône, titre, sous-titre, tarif optionnel et pastille
/// radio. Utilisée pour les modes de livraison et les moyens de paiement.
///
/// Exemple :
///   SelectableOptionWidget(
///     title: deliveryHome,
///     subtitle: deliveryHomeDelay,
///     price: "1 000 FCFA",
///     icon: Icons.delivery_dining_rounded,
///     iconColor: errorColor,
///     selected: deliveryMode == deliveryHome,
///     onTap: () => ...,
///   )
class SelectableOptionWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final bool selected;
  final VoidCallback onTap;

  /// Tarif affiché à droite (optionnel) — ex : « 1 000 FCFA »
  final String? price;

  const SelectableOptionWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.selected,
    required this.onTap,
    this.price,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? _optionPrimary : _optionBorder,
            width: selected ? 1.6 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 20, color: iconColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontFamily: "Manrope",
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      color: _optionText,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: "Manrope",
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: _optionSecondary,
                    ),
                  ),
                ],
              ),
            ),
            if (price != null) ...[
              const SizedBox(width: 8),
              Text(
                price!,
                style: const TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                  color: _optionText,
                ),
              ),
            ],
            const SizedBox(width: 10),
            buildRadio(selected),
          ],
        ),
      ),
    );
  }

  /// Pastille radio : pastille pleine bleu pétrole si sélectionnée
  Widget buildRadio(bool selected) {
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: selected ? _optionPrimary : _optionRadioOff,
          width: 2,
        ),
      ),
      child: selected
          ? Center(
              child: Container(
                width: 11,
                height: 11,
                decoration: const BoxDecoration(
                  color: _optionPrimary,
                  shape: BoxShape.circle,
                ),
              ),
            )
          : null,
    );
  }
}
