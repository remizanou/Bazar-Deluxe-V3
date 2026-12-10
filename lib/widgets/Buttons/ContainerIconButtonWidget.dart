import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../base/Consts/colors.dart';

/// ─── Bouton icône global ───────────────────────────────────────────────────
/// Cercle / carré arrondi contenant une icône (retour, favori, partage...).
class ContainerIconButtonWidget extends StatelessWidget {
  final double? height;
  final double? width;
  final IconData icon;

  /// Couleur de l'icône
  final Color? color;

  /// Couleur de fond (transparent par défaut)
  final Color? backgroundColor;
  final Color? borderColor;
  final double? iconSize;
  final double? radius;
  final double? padding;
  final Function()? onTap;
  final EdgeInsetsGeometry? margin;

  /// Nombre affiché en pastille (notifications, panier...)
  final int? badge;

  const ContainerIconButtonWidget({
    super.key,
    this.height,
    this.width,
    required this.icon,
    this.onTap,
    this.color,
    this.backgroundColor,
    this.borderColor,
    this.iconSize,
    this.radius,
    this.padding,
    this.margin,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    final Widget child = InkWell(
      borderRadius: BorderRadius.circular(radius ?? 30),
      onTap: onTap,
      child: Container(
        height: height ?? 40,
        width: width ?? 40,
        padding: EdgeInsets.all(padding ?? 8),
        margin: margin,
        decoration: BoxDecoration(
          color: backgroundColor ?? whiteColor,
          borderRadius: BorderRadius.circular(radius ?? 30),
          border: Border.all(color: borderColor ?? Colors.transparent),
        ),
        child: Icon(
          icon,
          size: iconSize ?? 22,
          color: color ?? textColor,
        ),
      ),
    );

    if (badge == null || badge == 0) return child;

    return SizedBox(
      height: height ?? 40,
      width: width ?? 40,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          child,
          Positioned(
            top: 2,
            right: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
              decoration: BoxDecoration(
                color: errorColor,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: whiteColor, width: 1.5),
              ),
              child: Text(
                badge! > 9 ? "9+" : "$badge",
                style: const TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  color: whiteColor,
                  height: 1.2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
