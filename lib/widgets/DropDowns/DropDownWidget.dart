import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Functions/size.dart';
import 'package:bazar_deluxe_v3/models/objectModel.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Dropdown global ───────────────────────────────────────────────────────
/// Sélecteur aligné sur le style des champs : coins arrondis 14 px, bordure
/// gris clair, focus bleu pétrole, police Manrope.
class DropDownWidget extends StatelessWidget {
  final List<ObjectModel> elements;
  final ObjectModel? elementSelected;
  final String hint;
  final FontWeight? fontWeight;
  final double? fontSize;
  final dynamic update;
  final double? height;

  const DropDownWidget({
    super.key,
    required this.elements,
    this.update,
    this.elementSelected,
    required this.hint,
    this.fontWeight,
    this.fontSize,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 54,
      width: WidthSize(context, null),
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor, width: 1.2),
      ),
      child: DropdownButton<ObjectModel>(
        value: elementSelected,
        borderRadius: BorderRadius.circular(16),
        underline: const SizedBox(),
        dropdownColor: whiteColor,
        icon: const Icon(Icons.keyboard_arrow_down_rounded, color: hintColor, size: 26),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        style: const TextStyle(
          fontFamily: "Manrope",
          color: textColor,
          fontSize: 14.5,
          fontWeight: FontWeight.w600,
        ),
        hint: Text(
          hint,
          style: TextStyle(
            fontFamily: "Manrope",
            fontSize: fontSize ?? 14,
            color: hintColor,
            fontWeight: fontWeight ?? FontWeight.w400,
          ),
        ),
        isExpanded: true,
        onChanged: (value) {
          if (update != null) update!(value);
        },
        items: List.generate(
          elements.length,
          (index) => DropdownMenuItem<ObjectModel>(
            value: elements[index],
            child: Text(elements[index].name),
          ),
        ),
      ),
    );
  }
}
