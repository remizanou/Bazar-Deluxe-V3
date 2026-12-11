import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/pages/OrdersPage/OrdersPageMixin.dart';
import 'package:bazar_deluxe_v3/widgets/Pages/pageWidget.dart';
import 'package:flutter/widgets.dart';

/// ─── Page Mes commandes (onglet Activité du BottomNavBar) ──────────────────
/// Liste des commandes et demandes de service de l'acheteur, avec leur statut.
/// Un tap ouvre le suivi détaillé (OrderDetailPage) ; le panier reste
/// accessible depuis l'icône de l'en-tête.
class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  static const String id = Routes.orders;

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> with OrdersPageMixin<OrdersPage> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(
      bottomNavBarIndex: 2,
      body: buildBody(context),
    );
  }
}
