import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Functions/FormatAmount.dart';
import 'package:bazar_deluxe_v3/base/Functions/goTo.dart';
import 'package:bazar_deluxe_v3/blocs/cartBloc/cart_store.dart';
import 'package:bazar_deluxe_v3/models/cartItemModel.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/ContainerIconButtonWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/buttonWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Empty/emptyStateWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Images/productImageWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Price/priceTextWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Quantity/quantitySelectorWidget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Mixin de la page Panier ───────────────────────────────────────────────
mixin CartPageMixin<T extends StatefulWidget> on State<T> {
  // ─── Variables ────────────────────────────────────────────────────────────

  // ─── Functions ────────────────────────────────────────────────────────────

  void increment(CartItemModel item) => cartStore.increment(item.product.id);

  void decrement(CartItemModel item) => cartStore.decrement(item.product.id);

  void remove(CartItemModel item) => cartStore.remove(item.product.id);

  /// Simulation de commande (données fictives)
  void onCheckout() {
    final String message = "Commande de ${FormatFCFA(cartStore.subtotal)} FCFA simulée — données fictives";
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void goToHome() => Goto(context, Routes.home);

  // ─── Widgets ──────────────────────────────────────────────────────────────

  Widget buildBody(BuildContext context) {
    return ListenableBuilder(
      listenable: cartStore,
      builder: (context, _) {
        if (cartStore.isEmpty) {
          return EmptyStateWidget(
            icon: Icons.shopping_bag_rounded,
            title: cartEmptyTitle,
            subtitle: cartEmptySubtitle,
            actionLabel: cartEmptyAction,
            onAction: goToHome,
          );
        }

        return Column(
          children: [
            buildHeader(context),
            Expanded(child: buildItemList(context)),
            buildSummary(context),
          ],
        );
      },
    );
  }

  /// Titre + nombre d'articles
  Widget buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        children: [
          /// Panier ouvert depuis l'onglet Activité : retour possible
          if (Navigator.canPop(context)) ...[
            ContainerIconButtonWidget(
              icon: Icons.arrow_back_rounded,
              backgroundColor: whiteColor,
              color: textColor,
              borderColor: borderColor,
              onTap: () => Navigator.pop(context),
            ),
            const SizedBox(width: 10),
          ],
          const Expanded(
            child: Text(
              cartTitle,
              style: TextStyle(
                fontFamily: "Manrope",
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: textColor,
                letterSpacing: -0.4,
              ),
            ),
          ),
          ListenableBuilder(
            listenable: cartStore,
            builder: (context, _) => Text(
              "${cartStore.count} article${cartStore.count > 1 ? "s" : ""}",
              style: const TextStyle(
                fontFamily: "Manrope",
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: hintColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Liste des lignes du panier
  Widget buildItemList(BuildContext context) {
    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      itemCount: cartStore.items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) => buildCartItem(cartStore.items[index]),
    );
  }

  /// Une ligne du panier
  Widget buildCartItem(CartItemModel item) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1),
        boxShadow: const [BoxShadow(color: shadowColor, blurRadius: 10, offset: Offset(0, 4))],
      ),
      child: Row(
        children: [
          ProductImageWidget(
            category: item.product.category,
            image: item.product.image,
            width: 64,
            height: 64,
            borderRadius: BorderRadius.circular(12),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.product.category,
                  style: const TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    color: hintColor,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    PriceTextWidget(price: item.product.price, fontSize: 14),
                    const Spacer(),
                    QuantitySelectorWidget(
                      quantity: item.quantity,
                      onIncrement: () => increment(item),
                      onDecrement: () => decrement(item),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Column(
            children: [
              ContainerIconButtonWidget(
                icon: Icons.close_rounded,
                height: 30,
                width: 30,
                iconSize: 16,
                backgroundColor: primaryLightColor,
                color: subTextColor,
                onTap: () => remove(item),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ],
      ),
    );
  }

  /// Sous-total + livraison + passage à la commande
  Widget buildSummary(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      decoration: const BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [BoxShadow(color: shadowColor, blurRadius: 20, offset: Offset(0, -6))],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                cartSubtotal,
                style: TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: subTextColor,
                ),
              ),
              PriceTextWidget(price: cartStore.subtotal, fontSize: 16),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                cartShipping,
                style: TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: subTextColor,
                ),
              ),
              const Text(
                cartShippingPending,
                style: TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: hintColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(height: 1),
          const SizedBox(height: 14),
          ButtonWidget(
            name: cartCheckout,
            icon: Icons.lock_outline_rounded,
            onPressed: onCheckout,
          ),
        ],
      ),
    );
  }

  // ─── Helpers ──────────────────────────────────────────────────────────────
}
