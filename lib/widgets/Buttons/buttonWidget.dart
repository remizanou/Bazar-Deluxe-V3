import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Functions/size.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Variants du bouton global de l'application.
enum ButtonVariant {
  /// Fond bleu pétrole, texte blanc (action principale)
  filled,

  /// Fond transparent, bordure bleu pétrole (action secondaire)
  outline,

  /// Fond bleu clair, texte bleu pétrole (action douce)
  light,

  /// Fond transparent, texte gris (action discrète)
  ghost,

  /// Fond rouge, texte blanc (destruction / alerte)
  danger,
}

/// ─── Bouton global de l'application ────────────────────────────────────────
/// Minimaliste et commercial : coins arrondis, hauteur 48 px (min. 44 px
/// pour l'accessibilité au pouce), police Manrope.
///
/// Exemple :
///   ButtonWidget(name: detailBuyNow, onPressed: onBuy)
///   ButtonWidget(name: detailAddToCart, variant: ButtonVariant.outline, ...)
class ButtonWidget extends StatelessWidget {
  final String name;
  final IconData? icon;
  final ButtonVariant variant;

  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;

  /// Couleurs explicites de l'état désactivé (onPressed == null ou isLoading).
  /// Par défaut : comportement historique du bouton global.
  final Color? disabledBackgroundColor;
  final Color? disabledForegroundColor;

  final double? radiusValue;
  final double? fontSize;
  final double? height;
  final double? width;
  final double? paddind;

  final bool isLoading;
  final bool expand;
  final Function()? onPressed;

  const ButtonWidget({
    super.key,
    required this.name,
    this.icon,
    this.variant = ButtonVariant.filled,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.disabledBackgroundColor,
    this.disabledForegroundColor,
    this.radiusValue,
    this.fontSize,
    this.height,
    this.width,
    this.paddind,
    this.isLoading = false,
    this.expand = true,
    this.onPressed,
  });

  /// Couleur de fond selon la variante
  Color _background(bool enabled) {
    if (!enabled) return primaryLightColor;
    switch (variant) {
      case ButtonVariant.filled:
        return primaryColor;
      case ButtonVariant.outline:
      case ButtonVariant.ghost:
        return whiteColor;
      case ButtonVariant.light:
        return primaryLightColor;
      case ButtonVariant.danger:
        return errorColor;
    }
  }

  /// Couleur du texte / icône selon la variante
  Color _foreground(bool enabled) {
    if (!enabled) return hintColor;
    switch (variant) {
      case ButtonVariant.filled:
        return whiteColor;
      case ButtonVariant.outline:
      case ButtonVariant.light:
        return primaryColor;
      case ButtonVariant.ghost:
        return subTextColor;
      case ButtonVariant.danger:
        return whiteColor;
    }
  }

  /// Bordure selon la variante
  BorderSide? _side(bool enabled) {
    if (borderColor != null) return BorderSide(color: borderColor!, width: 1.5);
    if (variant == ButtonVariant.outline) {
      return BorderSide(
        color:
            borderColor ?? (enabled ? primaryColor : const Color(0xFFE3EAF0)),
        width: 1.5,
      );
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final bool enabled = onPressed != null && !isLoading;
    final Color bg = backgroundColor ?? _background(enabled);
    final Color fg = foregroundColor ?? _foreground(enabled);

    final Widget button = SizedBox(
      height: height ?? 48,
      width: expand ? (width ?? WidthSize(context, null)) : width,
      child: ElevatedButton(
        onPressed: enabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          foregroundColor: fg,
          disabledBackgroundColor: disabledBackgroundColor ?? bg,
          disabledForegroundColor: disabledForegroundColor ?? fg,
          elevation: 0,
          padding: EdgeInsets.symmetric(
            horizontal: paddind ?? 20,
            vertical: 12,
          ),
          side: _side(enabled),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusValue ?? 14),
          ),
        ),
        child: isLoading
            ? SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(strokeWidth: 2.5, color: fg),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 19, color: fg),
                    const SizedBox(width: 8),
                  ],
                  Flexible(
                    child: Text(
                      name,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: "Manrope",
                        fontSize: fontSize ?? 15,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.2,
                        color: fg,
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );

    return expand ? button : Center(child: button);
  }
}
