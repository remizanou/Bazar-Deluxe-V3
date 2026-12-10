import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../base/Consts/colors.dart' as palette;
import '../../base/Functions/textTheme.dart';

/// ─── Champ de texte global ─────────────────────────────────────────────────
/// Un seul widget pour tous les champs de l'application : recherche, formulaires
/// d'annonce, connexion... Seuls les paramètres changent.
/// Style : coins arrondis 14 px, fond bleu clair/blanc, focus bleu pétrole,
/// erreurs affichées sous le champ concerné.
///
/// Exemple :
///   TextFieldWidget(controller: searchCtrl, hintText: searchHint, prefix: Icon(...))
class TextFieldWidget extends StatelessWidget {
  final dynamic controller;
  final String? hintText;
  final String? label;
  final bool? obscureText;
  final bool? readOnly;
  final bool? autoFocus;

  final Color? fillColor;
  final Color? cursorColor;
  final Color? textColor;
  final Color? hintColor;
  final Color? borderColor;

  final TextInputType? keyboardType;
  final Widget? prefix;
  final Widget? inputSuffix;
  final Widget? suffix;
  final double? prefixHeight;
  final double? prefixWidth;
  final double? suffixHeight;
  final double? suffixWidth;

  final double? borderRadius;
  final double? labelFontSize;
  final double? fontSize;
  final double? hintSize;
  final double? letterSpace;
  final double? textHeight;
  final double? verticalMargin;
  final double? contentPadding;
  final int? inputLength;
  final int? minLine;
  final int? maxLine;

  final FocusNode? focusNode;
  final Function(String)? onSubmitted;
  final Function(String)? onChanged;
  final Function()? onTap;
  final String? Function(String?)? validator;

  /// Message d'erreur affiché sous le champ (sans validation)
  final String? errorText;

  const TextFieldWidget({
    super.key,
    this.controller,
    this.hintText,
    this.label,
    this.obscureText,
    this.readOnly,
    this.autoFocus,
    this.fillColor,
    this.cursorColor,
    this.textColor,
    this.hintColor,
    this.borderColor,
    this.keyboardType,
    this.prefix,
    this.inputSuffix,
    this.suffix,
    this.prefixHeight,
    this.prefixWidth,
    this.suffixHeight,
    this.suffixWidth,
    this.borderRadius,
    this.labelFontSize,
    this.fontSize,
    this.hintSize,
    this.letterSpace,
    this.textHeight,
    this.verticalMargin,
    this.contentPadding,
    this.inputLength,
    this.minLine,
    this.maxLine,
    this.focusNode,
    this.onSubmitted,
    this.onChanged,
    this.onTap,
    this.validator,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final double radius = borderRadius ?? 14;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: verticalMargin ?? 6),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText ?? false,
        keyboardType: keyboardType,
        readOnly: readOnly ?? false,
        focusNode: focusNode,
        textCapitalization: TextCapitalization.sentences,
        cursorColor: cursorColor ?? palette.primaryColor,
        onFieldSubmitted: onSubmitted,
        autofocus: autoFocus ?? false,
        onTap: onTap,
        onChanged: onChanged,
        validator: validator,
        maxLines: maxLine ?? 1,
        minLines: minLine ?? 1,
        scrollPhysics: const BouncingScrollPhysics(),
        inputFormatters: [
          if (inputLength != null) LengthLimitingTextInputFormatter(inputLength),
        ],
        style: TextStyle(
          fontFamily: "Manrope",
          fontSize: fontSize ?? 15,
          height: textHeight ?? 1.4,
          color: textColor ?? palette.textColor,
          overflow: TextOverflow.ellipsis,
          fontWeight: FontWeight.w500,
          letterSpacing: letterSpace ?? 0,
        ),
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: borderColor ?? (errorText != null ? palette.errorColor : palette.borderColor), width: 1.2),
            borderRadius: BorderRadius.circular(radius),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: errorText != null ? palette.errorColor : palette.primaryColor, width: 1.5),
            borderRadius: BorderRadius.circular(radius),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: palette.errorColor, width: 1.2),
            borderRadius: BorderRadius.circular(radius),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: palette.errorColor, width: 1.5),
            borderRadius: BorderRadius.circular(radius),
          ),
          contentPadding: EdgeInsets.all(contentPadding ?? 14),
          suffixIcon: suffix,
          suffix: inputSuffix,
          suffixIconConstraints: BoxConstraints.expand(width: suffixWidth ?? 40, height: suffixHeight ?? 24),
          prefixIcon: prefix,
          prefixIconConstraints: BoxConstraints.expand(width: prefixWidth ?? 44, height: prefixHeight ?? 24),
          filled: true,
          fillColor: fillColor ?? palette.whiteColor,
          hintText: hintText,
          errorText: errorText,
          labelText: label,
          labelStyle: TitleMedium(context).copyWith(color: hintColor ?? palette.hintColor, fontSize: labelFontSize),
          hintStyle: TextStyle(
            fontFamily: "Manrope",
            fontSize: hintSize ?? 14,
            fontWeight: FontWeight.w400,
            color: hintColor ?? palette.hintColor,
          ),
          errorStyle: const TextStyle(
            fontFamily: "Manrope",
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: palette.errorColor,
            height: 1.3,
          ),
        ),
      ),
    );
  }
}
