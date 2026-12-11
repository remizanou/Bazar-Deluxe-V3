import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/pages/CheckoutPage/CheckoutPaymentPageMixin.dart';
import 'package:flutter/widgets.dart';

/// ─── Page Paiement (étape 2 du parcours d'achat) ───────────────────────────
/// Paiement à la livraison, Mobile Money (T-Money / Flooz) ou portefeuille,
/// récapitulatif des montants, puis « Payer » : écran de traitement puis
/// confirmation et suivi de la commande (OrderDetailPage).
///
/// Arguments reçus via la route (construits par CheckoutDeliveryPage) :
///   {"productId", "quantity", "city", "address", "phone", "dialCode",
///    "deliveryMode", "deliveryFee", "note"}
class CheckoutPaymentPage extends StatefulWidget {
  const CheckoutPaymentPage({super.key});

  static const String id = Routes.checkoutPayment;

  @override
  State<CheckoutPaymentPage> createState() => _CheckoutPaymentPageState();
}

class _CheckoutPaymentPageState extends State<CheckoutPaymentPage>
    with CheckoutPaymentPageMixin<CheckoutPaymentPage> {
  @override
  void dispose() {
    disposeControllers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => buildPage(context);
}
