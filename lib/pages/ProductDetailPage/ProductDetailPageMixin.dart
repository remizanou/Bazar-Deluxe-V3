import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Functions/goTo.dart';
import 'package:bazar_deluxe_v3/blocs/cartBloc/cart_store.dart';
import 'package:bazar_deluxe_v3/blocs/favoriteBloc/favorite_store.dart';
import 'package:bazar_deluxe_v3/data/mocks/mockProducts.dart';
import 'package:bazar_deluxe_v3/models/productModel.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/ContainerIconButtonWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/buttonWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Images/productImageWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Price/priceTextWidget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Mixin de la page Fiche produit ────────────────────────────────────────
mixin ProductDetailPageMixin<T extends StatefulWidget> on State<T> {
  // ─── Variables ────────────────────────────────────────────────────────────

  /// Produit affiché (identifiant reçu via les arguments de la route)
  ProductModel get product {
    final arguments = ModalRoute.of(context)?.settings.arguments;
    if (arguments is Map<String, dynamic> && arguments["productId"] != null) {
      return MockProducts.byId(arguments["productId"].toString());
    }
    return MockProducts.list.first;
  }

  // ─── Functions ────────────────────────────────────────────────────────────

  bool get isFavorite => favoriteStore.contains(product);

  void toggleFavorite() => favoriteStore.toggle(product);

  /// Ajoute au panier et confirme (retours visuels clairs)
  void onAddToCart() {
    cartStore.add(product);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text(detailAdded)));
  }

  /// Acheter : ajoute au panier puis ouvre l'onglet Panier (Goto)
  void onBuyNow() {
    cartStore.add(product);
    Goto(context, Routes.cart);
  }

  void onContactSeller() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text(comingSoon)));
  }

  // ─── Widgets ──────────────────────────────────────────────────────────────

  Widget buildBody(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(top: 4, bottom: 20),
            children: [
              buildImage(context),
              const SizedBox(height: 16),
              buildTitleAndPrice(context),
              const SizedBox(height: 16),
              buildSellerCard(context),
              const SizedBox(height: 16),
              buildDescriptionCard(context),
              const SizedBox(height: 12),
              buildDeliveryCard(context),
            ],
          ),
        ),
        buildBottomActions(context),
      ],
    );
  }

  /// Bouton favori (favori / vide)
  Widget buildFavoriteButton(BuildContext context) {
    return ListenableBuilder(
      listenable: favoriteStore,
      builder: (context, _) {
        final bool favorite = favoriteStore.contains(product);
        return ContainerIconButtonWidget(
          icon: favorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          color: favorite ? errorColor : primaryColor,
          backgroundColor: primaryLightColor,
          onTap: toggleFavorite,
        );
      },
    );
  }

  /// Photo du produit (grand format)
  Widget buildImage(BuildContext context) {
    return Stack(
      children: [
        ProductImageWidget(
          category: product.category,
          image: product.image,
          width: double.infinity,
          height: 260,
          iconSize: 72,
          borderRadius: BorderRadius.circular(20),
        ),
        if (product.isNew)
          Positioned(
            top: 12,
            left: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: secondaryColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                "Nouveau",
                style: TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: whiteColor,
                ),
              ),
            ),
          ),
        Positioned(
          bottom: 12,
          right: 12,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [BoxShadow(color: shadowColor, blurRadius: 8, offset: Offset(0, 2))],
            ),
            child: Text(
              product.category,
              style: const TextStyle(
                fontFamily: "Manrope",
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: primaryColor,
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Titre + prix + stock
  Widget buildTitleAndPrice(BuildContext context) {
    final bool lowStock = product.stock <= 4;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          product.name,
          style: const TextStyle(
            fontFamily: "Manrope",
            fontSize: 21,
            height: 1.25,
            fontWeight: FontWeight.w800,
            color: textColor,
            letterSpacing: -0.4,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            PriceTextWidget(price: product.price, fontSize: 24),
            const SizedBox(width: 10),
            Padding(
              padding: const EdgeInsets.only(bottom: 3),
              child: Text(
                product.condition,
                style: const TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: hintColor,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          lowStock ? "Plus que ${product.stock} en stock" : "En stock (${product.stock})",
          style: TextStyle(
            fontFamily: "Manrope",
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: lowStock ? errorColor : successColor,
          ),
        ),
      ],
    );
  }

  /// Carte vendeur
  Widget buildSellerCard(BuildContext context) {
    return Material(
      color: whiteColor,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onContactSeller,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor, width: 1),
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: const BoxDecoration(
                  color: primaryLightColor,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.storefront_rounded, size: 20, color: primaryColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.sellerName,
                      style: const TextStyle(
                        fontFamily: "Manrope",
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: textColor,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded, size: 14, color: warningColor),
                        const SizedBox(width: 3),
                        Text(
                          "${product.sellerRating} · vendeur",
                          style: const TextStyle(
                            fontFamily: "Manrope",
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: subTextColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, size: 22, color: hintColor),
            ],
          ),
        ),
      ),
    );
  }

  /// Description
  Widget buildDescriptionCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            detailDescription,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: textColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            product.description,
            style: const TextStyle(
              fontFamily: "Manrope",
              fontSize: 13.5,
              height: 1.6,
              fontWeight: FontWeight.w400,
              color: subTextColor,
            ),
          ),
        ],
      ),
    );
  }

  /// Livraison estimée + localisation
  Widget buildDeliveryCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: primaryLightColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.local_shipping_rounded, size: 22, color: primaryColor),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  detailDelivery,
                  style: TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: subTextColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  product.deliveryDelay,
                  style: const TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                "Expédié depuis",
                style: TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: subTextColor,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                product.location,
                style: const TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: primaryColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Actions : Ajouter au panier / Acheter
  Widget buildBottomActions(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: const BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [BoxShadow(color: shadowColor, blurRadius: 20, offset: Offset(0, -6))],
      ),
      child: Row(
        children: [
          Expanded(
            child: ButtonWidget(
              name: detailAddToCart,
              icon: Icons.shopping_bag_outlined,
              variant: ButtonVariant.outline,
              onPressed: onAddToCart,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ButtonWidget(
              name: detailBuyNow,
              icon: Icons.bolt_rounded,
              onPressed: onBuyNow,
            ),
          ),
        ],
      ),
    );
  }

  // ─── Helpers ──────────────────────────────────────────────────────────────
}
