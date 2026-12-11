import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/pages/ServiceRequestPage/ServiceRequestSuccessPageMixin.dart';
import 'package:flutter/widgets.dart';

/// ─── Page Demande de service (confirmation + suivi) ────────────────────────
/// Affichée après l'envoi : récapitulatif de la demande, note tarifaire et
/// suivi en 4 étapes (envoi → confirmation → planification → réalisation).
///
/// Arguments reçus via la route (construits par ServiceRequestPageMixin) :
///   {"productId", "ref", "date", "slot", "place", "district",
///    "dialCode", "phone", "message"}
class ServiceRequestSuccessPage extends StatefulWidget {
  const ServiceRequestSuccessPage({super.key});

  static const String id = Routes.serviceRequestSuccess;

  @override
  State<ServiceRequestSuccessPage> createState() =>
      _ServiceRequestSuccessPageState();
}

class _ServiceRequestSuccessPageState extends State<ServiceRequestSuccessPage>
    with ServiceRequestSuccessPageMixin<ServiceRequestSuccessPage> {
  @override
  Widget build(BuildContext context) => buildPage(context);
}
