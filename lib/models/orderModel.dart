import '../base/Consts/strings.dart';
import 'productModel.dart';

/// ─── Modèle de commande / demande de service ───────────────────────────────
/// Une commande regroupe un achat de produit (référence « BD-… ») ou une
/// demande de service envoyée à un prestataire (référence « RS-… »).
///
/// Elle porte le récapitulatif affiché dans l'onglet « Activité »
/// (Mes commandes) et le suivi en plusieurs étapes (voir [steps]).
class OrderModel {
  /// Référence numérique seule (« 5334 ») — affichée « BD-5334 » / « RS-5334 »
  final String ref;

  /// Article acheté ou service demandé
  final ProductModel product;

  /// Quantité achetée (toujours 1 pour une demande de service)
  final int quantity;

  /// Frais de livraison retenus en FCFA (0 pour une demande de service)
  final int deliveryFee;

  /// Moyen de paiement choisi : "T-Money", "Flooz", "Paiement à la livraison"…
  /// Chaîne vide pour une demande de service (aucun paiement effectué).
  final String paymentLabel;

  /// Ville de livraison (produit) — ville du prestataire (service)
  final String city;

  /// Adresse de livraison / quartier
  final String address;

  /// Téléphone du destinataire / du demandeur
  final String phone;
  final String dialCode;

  /// "À domicile" / "Point relais" — ou le lieu de la prestation
  final String deliveryMode;

  /// Note laissée au livreur (optionnelle)
  final String note;

  /// Code à 4 chiffres remis au livreur (produits uniquement)
  final String confirmationCode;

  // ─── Demande de service uniquement ────────────────────────────────────────
  final String date; // date ISO
  final String slot; // Matin / Après-midi / Soir
  final String place; // Chez moi / Chez le prestataire / À distance
  final String message; // description du besoin

  /// Étapes du suivi déjà franchies (1 = première étape)
  int step;

  final DateTime createdAt;

  OrderModel({
    required this.ref,
    required this.product,
    this.quantity = 1,
    this.deliveryFee = 0,
    this.paymentLabel = "",
    this.city = "",
    this.address = "",
    this.phone = "",
    this.dialCode = "",
    this.deliveryMode = "",
    this.note = "",
    this.confirmationCode = "",
    this.date = "",
    this.slot = "",
    this.place = "",
    this.message = "",
    this.step = 1,
    required this.createdAt,
  });

  // ─── Identité ──────────────────────────────────────────────────────────────

  /// Vrai si la commande concerne un service (référence « RS-… »)
  bool get isService => product.isService;

  /// Référence complète affichée : « BD-5334 » ou « RS-7904 »
  String get reference => isService ? "RS-$ref" : "BD-$ref";

  /// Référence formatée pour un titre de carte (« N° BD-5334 »)
  String get refLabel => (isService ? orderRefService : orderRefProduct)
      .replaceAll("%s", ref);

  /// Préfixe de la ligne de liste : « Service · N° RS-7904 »
  String get listLine =>
      (isService ? ordersServiceRef : ordersProductRef)
          .replaceAll("%s", reference);

  // ─── Montants ──────────────────────────────────────────────────────────────

  /// Sous-total articles (prix × quantité)
  int get subtotal => product.price * quantity;

  /// Total à payer (sous-total + livraison)
  int get total => subtotal + deliveryFee;

  // ─── Suivi ─────────────────────────────────────────────────────────────────

  /// Étapes du suivi selon le type de commande
  List<String> get steps => isService
      ? const [
            trackingSent,
            trackingConfirmed,
            trackingScheduled,
            trackingDone,
          ]
      : const [
            orderStepReceived,
            orderStepPaid,
            orderStepToAssign,
            orderStepCourier,
            orderStepPicked,
            orderStepShipping,
            orderStepDelivered,
          ];

  /// Nombre total d'étapes du suivi
  int get totalSteps => steps.length;

  /// Vrai lorsque toutes les étapes sont franchies
  bool get isCompleted => step >= totalSteps;

  /// Libellé de l'état affiché (badge de la fiche + ligne de la liste)
  String get statusLabel {
    if (isService) {
      switch (step) {
        case 1:
          return requestStatusWaiting;
        case 2:
          return requestStatusConfirmed;
        case 3:
          return requestStatusScheduled;
        default:
          return requestStatusDone;
      }
    }

    /// Produit : l'état est la dernière étape franchie
    final int index = (step < 1 ? 1 : step > totalSteps ? totalSteps : step) - 1;
    return steps[index];
  }

  /// Contact affiché : "+228 90 12 34 56"
  String get contactLine {
    if (phone.isEmpty) return "—";
    if (dialCode.isEmpty || phone.startsWith("+")) return phone;
    return "$dialCode $phone";
  }

  /// Passe à l'étape suivante du suivi (démonstration)
  void nextStep() {
    if (isCompleted) return;
    step += 1;
  }
}
