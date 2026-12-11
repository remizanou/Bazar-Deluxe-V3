import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/pages/CartPage/CartPageMixin.dart';
import 'package:bazar_deluxe_v3/widgets/Pages/pageWidget.dart';
import 'package:flutter/widgets.dart';

/// ─── Page Panier ────────────────────────────────────────────────────────────
/// Ouverte depuis l'onglet Activité (icône panier de l'en-tête) :
/// quantités modifiables, sous-total, passage à la commande.
class CartPage extends StatefulWidget {
  const CartPage({super.key});

  static const String id = Routes.cart;

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> with CartPageMixin<CartPage> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(
      bottomNavBarIndex: 2,
      body: buildBody(context),
    );
  }
}
