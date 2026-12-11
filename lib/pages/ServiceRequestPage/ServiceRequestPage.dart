import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/pages/ServiceRequestPage/ServiceRequestPageMixin.dart';
import 'package:flutter/widgets.dart';

/// ─── Page Demander ce service (formulaire) ─────────────────────────────────
/// Récapitulatif de la prestation puis formulaire : pays, date souhaitée,
/// créneau, lieu de prestation, quartier, téléphone, description du besoin.
/// « Envoyer la demande » affiche l'écran d'envoi puis ouvre la confirmation
/// avec le suivi de la demande (ServiceRequestSuccessPage).
///
/// Identifiant du service passé par `arguments` de la route :
///   {"productId": "..."}
class ServiceRequestPage extends StatefulWidget {
  const ServiceRequestPage({super.key});

  static const String id = Routes.serviceRequest;

  @override
  State<ServiceRequestPage> createState() => _ServiceRequestPageState();
}

class _ServiceRequestPageState extends State<ServiceRequestPage>
    with ServiceRequestPageMixin<ServiceRequestPage> {
  @override
  void dispose() {
    disposeControllers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => buildPage(context);
}
