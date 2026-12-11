import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/pages/CheckoutPage/CheckoutDeliveryPageMixin.dart';
import 'package:flutter/widgets.dart';

/// ─── Page Livraison (étape 1 du parcours d'achat) ──────────────────────────
/// Pays, ville, adresse, téléphone du destinataire, mode de livraison et
/// note au livreur, puis passage au paiement.
///
/// Arguments reçus via la route (construits par le détail produit) :
///   {"productId": "...", "quantity": 1}
class CheckoutDeliveryPage extends StatefulWidget {
  const CheckoutDeliveryPage({super.key});

  static const String id = Routes.checkoutDelivery;

  @override
  State<CheckoutDeliveryPage> createState() => _CheckoutDeliveryPageState();
}

class _CheckoutDeliveryPageState extends State<CheckoutDeliveryPage>
    with CheckoutDeliveryPageMixin<CheckoutDeliveryPage> {
  @override
  void dispose() {
    disposeControllers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => buildPage(context);
}
