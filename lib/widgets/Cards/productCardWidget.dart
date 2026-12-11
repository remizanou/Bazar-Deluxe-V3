import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/blocs/favoriteBloc/favorite_store.dart';
import 'package:bazar_deluxe_v3/models/productModel.dart';
import 'package:bazar_deluxe_v3/widgets/Images/productImageWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Price/priceTextWidget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Carte produit globale ─────────────────────────────────────────────────
/// Carte arrondie : photo mise en valeur, favori, nom, catégorie, prix et
/// alerte de stock. Utilisée par l'accueil, la recherche et la fiche produit.
class ProductCardWidget extends StatelessWidget {
  final ProductModel product;
  final Function()? onTap;
  final double? imageHeight;
  final bool showStockAlert;

  const ProductCardWidget({
    super.key,
    required this.product,
    this.onTap,
    this.imageHeight,
    this.showStockAlert = true,
  });

  @override
  Widget build(BuildContext context) {
    final bool lowStock = showStockAlert && product.stock > 0 && product.stock <= 4;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Ink(
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: borderColor, width: 1),
            boxShadow: const [
              BoxShadow(color: shadowColor, blurRadius: 12, offset: Offset(0, 4)),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                /// Photo + favori
                Stack(
                  children: [
                    ProductImageWidget(
                      category: product.category,
                      image: product.image,
                      width: double.infinity,
                      height: imageHeight ?? 126,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    Positioned(
                      top: 6,
                      right: 6,
                      child: _FavoriteButton(product: product),
                    ),
                    if (product.isNew)
                      Positioned(
                        top: 6,
                        left: 6,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: secondaryColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            "Nouveau",
                            style: TextStyle(
                              fontFamily: "Manrope",
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: whiteColor,
                            ),
                          ),
                        ),
                      ),
                    if (product.isService)
                      Positioned(
                        bottom: 6,
                        left: 6,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: whiteColor,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: const [
                              BoxShadow(color: shadowColor, blurRadius: 8, offset: Offset(0, 2)),
                            ],
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.handyman_rounded, size: 11, color: primaryColor),
                              SizedBox(width: 4),
                              Text(
                                badgeService,
                                style: TextStyle(
                                  fontFamily: "Manrope",
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: primaryColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 8),

                /// Nom
                Text(
                  product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 13.5,
                    height: 1.3,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),

                const SizedBox(height: 2),

                /// Catégorie
                Text(
                  product.category,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    color: hintColor,
                  ),
                ),

                const SizedBox(height: 6),

                /// Prix
                PriceTextWidget(price: product.price, fontSize: 14.5),

                /// Alerte de stock
                if (lowStock)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      "Plus que ${product.stock} en stock",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: "Manrope",
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: errorColor,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Bouton favori (cœur) présent sur la photo du produit.
class _FavoriteButton extends StatelessWidget {
  final ProductModel product;

  const _FavoriteButton({required this.product});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: favoriteStore,
      builder: (context, _) {
        final bool isFavorite = favoriteStore.contains(product);
        return GestureDetector(
          onTap: () => favoriteStore.toggle(product),
          child: Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: whiteColor,
              shape: BoxShape.circle,
              boxShadow: const [BoxShadow(color: shadowColor, blurRadius: 8, offset: Offset(0, 2))],
            ),
            child: Icon(
              isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              size: 17,
              color: isFavorite ? errorColor : hintColor,
            ),
          ),
        );
      },
    );
  }
}
