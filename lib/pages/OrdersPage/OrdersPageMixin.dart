import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Functions/goTo.dart';
import 'package:bazar_deluxe_v3/blocs/cartBloc/cart_store.dart';
import 'package:bazar_deluxe_v3/blocs/orderBloc/order_store.dart';
import 'package:bazar_deluxe_v3/models/orderModel.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/ContainerIconButtonWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Empty/emptyStateWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Images/productImageWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Price/priceTextWidget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Mixin de la page Mes commandes ────────────────────────────────────────
/// Liste des commandes (achats) et demandes de service avec leur statut.
/// Un tap ouvre le suivi de la commande ; l'icône de l'en-tête ouvre le panier.
mixin OrdersPageMixin<T extends StatefulWidget> on State<T> {
  // ─── Functions ────────────────────────────────────────────────────────────

  /// Ouvre le suivi détaillé de la commande
  void openOrder(OrderModel order) {
    GotoReturn(context, Routes.orderDetail, {"ref": order.ref});
  }

  /// Ouvre le panier (conservé en dehors de la barre de navigation)
  void openCart() => GotoReturn(context, Routes.cart, null);

  void goToHome() => Goto(context, Routes.home);

  // ─── Widgets ──────────────────────────────────────────────────────────────

  Widget buildBody(BuildContext context) {
    return ListenableBuilder(
      listenable: orderStore,
      builder: (context, _) {
        if (orderStore.isEmpty) {
          return EmptyStateWidget(
            icon: Icons.receipt_long_rounded,
            title: ordersEmptyTitle,
            subtitle: ordersEmptySubtitle,
            actionLabel: ordersEmptyAction,
            onAction: goToHome,
          );
        }

        return Column(
          children: [
            buildHeader(context),
            Expanded(child: buildOrderList(context)),
          ],
        );
      },
    );
  }

  /// Titre + accès au panier
  Widget buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              ordersTitle,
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
            builder: (context, _) => ContainerIconButtonWidget(
              icon: Icons.shopping_bag_rounded,
              backgroundColor: whiteColor,
              color: primaryColor,
              borderColor: borderColor,
              badge: cartStore.count,
              onTap: openCart,
            ),
          ),
        ],
      ),
    );
  }

  /// Liste des commandes
  Widget buildOrderList(BuildContext context) {
    final orders = orderStore.items;

    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
      itemCount: orders.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) => buildOrderCard(orders[index]),
    );
  }

  /// Une ligne de commande : visuel, titre, référence, statut et montant
  Widget buildOrderCard(OrderModel order) {
    return Material(
      color: whiteColor,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => openOrder(order),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor, width: 1),
            boxShadow: const [
              BoxShadow(color: shadowColor, blurRadius: 10, offset: Offset(0, 4)),
            ],
          ),
          child: Row(
            children: [
              ProductImageWidget(
                category: order.product.category,
                image: order.product.image,
                width: 56,
                height: 56,
                iconSize: 26,
                borderRadius: BorderRadius.circular(12),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: "Manrope",
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: textColor,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      order.listLine,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: "Manrope",
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: hintColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      order.statusLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: "Manrope",
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              PriceTextWidget(price: order.total, fontSize: 14),
            ],
          ),
        ),
      ),
    );
  }
}
