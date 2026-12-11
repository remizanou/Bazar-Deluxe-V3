import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Sélecteur segmenté global ─────────────────────────────────────────────
/// Ligne de pastilles interchangeables : pays, créneau, lieu de prestation...
/// Style doux et professionnel : piste bleu nuit très clair, pastille active
/// blanche, bordure bleu pétrole et texte assorti.
///
/// Exemple :
///   SegmentedChoiceWidget(
///     options: [requestSlotMorning, requestSlotAfternoon, requestSlotEvening],
///     selected: slot,
///     onSelected: (value) => setState(() => slot = value),
///   )
class SegmentedChoiceWidget extends StatelessWidget {
  final List<String> options;
  final String? selected;
  final Function(String) onSelected;

  /// Hauteur des pastilles
  final double height;
  final double fontSize;

  const SegmentedChoiceWidget({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
    this.height = 42,
    this.fontSize = 13,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: dividerColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          for (int index = 0; index < options.length; index++) ...[
            if (index > 0) const SizedBox(width: 4),
            Expanded(
              child: _Segment(
                label: options[index],
                selected: options[index] == selected,
                height: height,
                fontSize: fontSize,
                onTap: () => onSelected(options[index]),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Pastille individuelle du sélecteur segmenté.
class _Segment extends StatelessWidget {
  final String label;
  final bool selected;
  final double height;
  final double fontSize;
  final VoidCallback onTap;

  const _Segment({
    required this.label,
    required this.selected,
    required this.height,
    required this.fontSize,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(11),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        height: height,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          color: selected ? whiteColor : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
          border: Border.all(
            color: selected ? primaryColor : Colors.transparent,
            width: 1.4,
          ),
          boxShadow: selected
              ? const [BoxShadow(color: shadowColor, blurRadius: 8, offset: Offset(0, 2))]
              : null,
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: fontSize,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
              color: selected ? primaryColor : subTextColor,
            ),
          ),
        ),
      ),
    );
  }
}
