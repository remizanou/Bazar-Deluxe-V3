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
import 'package:bazar_deluxe_v3/widgets/Quantity/quantitySelectorWidget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Mixin de la page Fiche détail ─────────────────────────────────────────
/// Deux types d'articles (voir ArticleType) :
///  • Produit — photo, stock, quantité, boutons « Ajouter au panier » / « Acheter » ;
///  • Service — avis de prestation, bouton « Demander ce service » qui ouvre
///    le formulaire ServiceRequestPage.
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

  /// Quantité choisie (produits uniquement)
  int quantity = 1;

  /// Quantité maximale : le stock restant (1 par défaut pour un service)
  int get maxQuantity => product.stock > 0 ? product.stock : 1;

  // ─── Functions ────────────────────────────────────────────────────────────

  bool get isFavorite => favoriteStore.contains(product);

  void toggleFavorite() => favoriteStore.toggle(product);

  void incrementQuantity() {
    if (quantity >= maxQuantity) return;
    setState(() => quantity += 1);
  }

  void decrementQuantity() {
    if (quantity <= 1) return;
    setState(() => quantity -= 1);
  }

  /// Ajoute au panier et confirme (retours visuels clairs)
  void onAddToCart() {
    cartStore.add(product, quantity: quantity);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text(detailAdded)));
  }

  /// Acheter : ouvre le parcours d'achat (livraison → paiement → suivi)
  void onBuyNow() {
    GotoReturn(context, Routes.checkoutDelivery, {
      "productId": product.id,
      "quantity": quantity,
    });
  }

  void onContactSeller() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text(comingSoon)));
  }

  /// Service : ouvre le formulaire « Demander ce service »
  void onRequestService() {
    GotoReturn(context, Routes.serviceRequest, {"productId": product.id});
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
              buildInfoCard(context),
              if (!product.isService) ...[
                const SizedBox(height: 12),
                buildQuantityCard(context),
              ],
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

  /// Photo du produit (grand format) + badge « Nouveau »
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
        if (product.isService)
          Positioned(
            bottom: 12,
            left: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: whiteColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [BoxShadow(color: shadowColor, blurRadius: 8, offset: Offset(0, 2))],
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.handyman_rounded, size: 13, color: primaryColor),
                  SizedBox(width: 5),
                  Text(
                    badgeService,
                    style: TextStyle(
                      fontFamily: "Manrope",
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: primaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  /// Titre + badge catégorie + prix + état / stock
  Widget buildTitleAndPrice(BuildContext context) {
    final bool lowStock = !product.isService && product.stock <= 4;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Titre (à gauche) + badge catégorie (à droite)
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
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
            ),
            const SizedBox(width: 10),
            _CategoryChip(label: product.category),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            PriceTextWidget(price: product.price, fontSize: 24),
            if (!product.isService) ...[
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
          ],
        ),

        /// Stock (produits uniquement — un service n'a pas de stock)
        if (!product.isService) ...[
          const SizedBox(height: 6),
          Text(
            lowStock
                ? detailStockAlert.replaceAll("%s", "${product.stock}")
                : detailStockIn.replaceAll("%s", "${product.stock}"),
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: lowStock ? errorColor : successColor,
            ),
          ),
        ],
      ],
    );
  }

  /// Carte vendeur / prestataire (avec badge « vérifié »)
  Widget buildSellerCard(BuildContext context) {
    final String verifiedLabel = product.isService
        ? detailVerifiedProvider
        : detailVerifiedSeller;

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
                child: Icon(
                  product.isService ? Icons.handyman_rounded : Icons.storefront_rounded,
                  size: 20,
                  color: primaryColor,
                ),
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
                          "${product.sellerRating} · ${product.verified ? verifiedLabel : product.role}",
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

  /// Livraison estimée (produit) ou avis de prestation (service)
  Widget buildInfoCard(BuildContext context) {
    final bool service = product.isService;
    final String title = (service ? detailServiceTitle : detailDeliveryTitle)
        .replaceAll("%s", product.city);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: primaryLightColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.location_on_rounded,
            size: 22,
            color: primaryColor,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 3),
                if (service)
                  const Text(
                    detailServiceNotice,
                    style: TextStyle(
                      fontFamily: "Manrope",
                      fontSize: 13,
                      height: 1.45,
                      fontWeight: FontWeight.w500,
                      color: subTextColor,
                    ),
                  )
                else
                  Text(
                    detailDeliveryValue
                        .replaceFirst("%s", product.deliveryDelay)
                        .replaceFirst(
                          "%s",
                          product.deliveryFee == null
                              ? "500"
                              : "${product.deliveryFee}",
                        ),
                    style: const TextStyle(
                      fontFamily: "Manrope",
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: subTextColor,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Sélecteur de quantité (produits uniquement)
  Widget buildQuantityCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            detailQuantity,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: textColor,
            ),
          ),
          QuantitySelectorWidget(
            quantity: quantity,
            onIncrement: incrementQuantity,
            onDecrement: decrementQuantity,
            canDecrement: quantity > 1,
          ),
        ],
      ),
    );
  }

  /// Actions : Ajouter au panier / Acheter — ou Demander ce service
  Widget buildBottomActions(BuildContext context) {
    /// Service : bouton unique pleine largeur
    if (product.isService) {
      return Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        decoration: const BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          boxShadow: [BoxShadow(color: shadowColor, blurRadius: 20, offset: Offset(0, -6))],
        ),
        child: ButtonWidget(
          name: detailRequestService,
          icon: Icons.handyman_rounded,
          onPressed: onRequestService,
        ),
      );
    }

    /// Produit : panier + achat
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

/// Badge arrondi de catégorie affiché à droite du titre (« Électronique »...)
class _CategoryChip extends StatelessWidget {
  final String label;

  const _CategoryChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 2),
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: primaryLightColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontFamily: "Manrope",
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
          color: primaryColor,
        ),
      ),
    );
  }
}
