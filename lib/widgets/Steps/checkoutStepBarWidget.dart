import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';


// ─── Palette du parcours d'achat ─────────────────────────────────────────────
const Color _stepPrimary = Color(0xFF16849A);
const Color _stepTrack = Color(0xFFE4E9ED);

/// ─── Barre d'étapes du parcours d'achat ────────────────────────────────────
/// 3 segments arrondis : Livraison → Paiement → Suivi.
/// Le segment en cours est rempli à moitié, les segments terminés sont
/// entièrement remplis — un retour doux et discret de la progression.
///
/// Exemple :
///   CheckoutStepBarWidget(current: 0) // étape Livraison
class CheckoutStepBarWidget extends StatelessWidget {
  /// Index de l'étape en cours (0 Livraison, 1 Paiement, 2 Suivi)
  final int current;

  const CheckoutStepBarWidget({super.key, required this.current});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 6, bottom: 20),
      child: Row(
        children: [
          for (int index = 0; index < 3; index++) ...[
            if (index > 0) const SizedBox(width: 6),
            Expanded(
              child: _StepSegment(
                filled: index < current,
                active: index == current,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Un segment de la barre d'étapes.
class _StepSegment extends StatelessWidget {
  final bool filled;
  final bool active;

  const _StepSegment({required this.filled, required this.active});

  @override
  Widget build(BuildContext context) {
    final double factor = filled ? 1 : (active ? 0.5 : 0);

    return Container(
      height: 5,
      decoration: BoxDecoration(
        color: _stepTrack,
        borderRadius: BorderRadius.circular(3),
      ),
      child: factor == 0
          ? null
          : Align(
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: factor,
                child: Container(
                  height: 5,
                  decoration: BoxDecoration(
                    color: _stepPrimary,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ),
    );
  }
}
