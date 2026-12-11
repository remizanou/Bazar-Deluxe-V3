import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/pages/OrderDetailPage/OrderDetailPageMixin.dart';
import 'package:flutter/widgets.dart';

/// ─── Page Suivi de commande ────────────────────────────────────────────────
/// Confirmation après paiement (« Commande confirmée ! ») et détail d'une
/// commande depuis l'onglet Activité : récapitulatif, code de confirmation
/// et suivi en plusieurs étapes que l'on peut faire avancer (démonstration).
///
/// Arguments reçus via la route :
///   {"ref": "5334", "fresh": true} — `fresh` affiche l'en-tête de succès.
class OrderDetailPage extends StatefulWidget {
  const OrderDetailPage({super.key});

  static const String id = Routes.orderDetail;

  @override
  State<OrderDetailPage> createState() => _OrderDetailPageState();
}

class _OrderDetailPageState extends State<OrderDetailPage>
    with OrderDetailPageMixin<OrderDetailPage> {
  @override
  Widget build(BuildContext context) => buildPage(context);
}
