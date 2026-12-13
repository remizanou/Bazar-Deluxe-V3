import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Chip de filtre générique ───────────────────────────────────────────────
/// Pastille à libellé (page Notifications...) : sélection = fond bleu pétrole.
class FilterChipWidget extends StatelessWidget {
  final String label;
  final bool selected;
  final Function()? onTap;

  const FilterChipWidget({
    super.key,
    required this.label,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(30),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          decoration: BoxDecoration(
            color: selected ? primaryColor : whiteColor,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: selected ? primaryColor : borderColor,
              width: 1.2,
            ),
            boxShadow: selected
                ? const [BoxShadow(color: Color(0x33147D98), blurRadius: 10, offset: Offset(0, 4))]
                : null,
          ),
          child: Text(
            label,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 13,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
              color: selected ? whiteColor : subTextColor,
            ),
          ),
        ),
      ),
    );
  }
}
