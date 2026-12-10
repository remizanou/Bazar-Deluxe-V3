import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/mocks/mockCategories.dart';

/// ─── Visuel d'un produit ───────────────────────────────────────────────────
/// Affiche la photo du produit (assets/images/) ou, à défaut, un placeholder
/// dégradé aux couleurs de sa catégorie avec l'icône de la catégorie.
///
/// Pour utiliser une vraie photo : renseignez `image` dans les mocks
/// (ex : image: "sac_cuir.png").
class ProductImageWidget extends StatelessWidget {
  final String? image;
  final String category;
  final double? width;
  final double? height;
  final double? iconSize;
  final BorderRadius? borderRadius;
  final BoxFit fit;

  const ProductImageWidget({
    super.key,
    required this.category,
    this.image,
    this.width,
    this.height,
    this.iconSize,
    this.borderRadius,
    this.fit = BoxFit.cover,
  });

  Widget _placeholder() {
    final cat = MockCategories.byName(category);
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [cat.color.withValues(alpha: 0.18), const Color(0xFFEAF5FB)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Icon(
          cat.icon,
          size: iconSize ?? 44,
          color: cat.color.withValues(alpha: 0.85),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Widget content = (image == null || image!.isEmpty)
        ? _placeholder()
        : Image.asset(
            "assets/images/$image",
            width: width,
            height: height,
            fit: fit,
            errorBuilder: (_, __, ___) => _placeholder(),
          );

    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(14),
      child: content,
    );
  }
}
