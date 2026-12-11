import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Functions/FormatAmount.dart';
import 'package:bazar_deluxe_v3/base/Functions/FormattedDate.dart';
import 'package:bazar_deluxe_v3/base/Functions/goTo.dart';
import 'package:bazar_deluxe_v3/blocs/orderBloc/order_store.dart';
import 'package:bazar_deluxe_v3/data/mocks/mockProducts.dart';
import 'package:bazar_deluxe_v3/models/productModel.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/buttonWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Pages/pageReturnWidgets.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

// ─── Palette de la maquette « Demande envoyée » ─────────────────────────────
const Color _successBorder = Color(0xFFE1E6EA);
const Color _successText = Color(0xFF202833);
const Color _successGrey = Color(0xFF74808A);
const Color _successPrimary = Color(0xFF16849A);

/// ─── Mixin de la page Demande de service (confirmation) ────────────────────
/// Récapitulatif de la demande + suivi en 4 étapes que l'on peut faire
/// avancer avec « Simuler l'étape suivante » (maquette de démonstration).
/// Les étapes sont stockées dans orderStore : la demande apparaît aussi
/// dans l'onglet Activité (Mes commandes) avec le même statut.
mixin ServiceRequestSuccessPageMixin<T extends StatefulWidget> on State<T> {
  // ─── Variables ────────────────────────────────────────────────────────────

  /// Nombre d'étapes du suivi
  static const int totalSteps = 4;

  /// Arguments reçus via la route
  Map<String, dynamic> get _args {
    final arguments = ModalRoute.of(context)?.settings.arguments;
    return arguments is Map<String, dynamic> ? arguments : const {};
  }

  /// Service concerné par la demande
  ProductModel get service =>
      MockProducts.byId((_args["productId"] ?? "").toString());

  /// Référence « RS-9434 »
  String get reference => (_args["ref"] ?? "0000").toString();

  /// Étapes déjà franchies (1 = demande envoyée), lues dans le store partagé
  int get completed => orderStore.byRefOrNull(reference)?.step ?? 1;

  // ─── Functions ────────────────────────────────────────────────────────────

  /// Passe à l'étape suivante du suivi (démonstration)
  void simulateNextStep() {
    if (completed >= totalSteps) return;
    orderStore.advance(reference);
    setState(() {});
  }

  // ─── Valeurs affichées ────────────────────────────────────────────────────

  /// Libellé de l'état : badge en haut à droite du récapitulatif
  String get statusLabel {
    switch (completed) {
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

  /// Couleur du badge d'état
  Color get statusColor {
    switch (completed) {
      case 1:
        return primaryColor;
      case 3:
        return warningColor;
      default:
        return successColor;
    }
  }

  /// "jeudi 24 décembre · Matin"
  String get dateLine {
    final String? raw = _args["date"]?.toString();
    final String? chosenSlot = _args["slot"]?.toString();
    String label = requestDateHint;
    if (raw != null && raw.isNotEmpty) {
      final DateTime? parsed = DateTime.tryParse(raw);
      label = parsed == null ? raw : FormatDateFrenchLong(parsed);
    }
    return (chosenSlot == null || chosenSlot.isEmpty) ? label : "$label · $chosenSlot";
  }

  /// "Chez moi · Tokoin, Kodjoviakopé"
  String get placeLine {
    final String place = _args["place"]?.toString() ?? "—";
    final String district = _args["district"]?.toString() ?? "";
    return district.isEmpty ? place : "$place · $district";
  }

  /// "+228 90 12 34 56"
  String get contactLine {
    final String phone = _args["phone"]?.toString() ?? "";
    if (phone.isEmpty) return "—";
    final String dial = _args["dialCode"]?.toString() ?? "";
    return dial.isEmpty ? phone : "$dial $phone";
  }

  /// Message décrit par l'acheteur
  String get messageLine {
    final String message = _args["message"]?.toString() ?? "";
    return message.isEmpty ? "—" : message;
  }

  /// Étapes du suivi
  List<String> get _steps => const [
        trackingSent,
        trackingConfirmed,
        trackingScheduled,
        trackingDone,
      ];

  // ─── Widgets ──────────────────────────────────────────────────────────────

  Widget buildPage(BuildContext context) {
    return PageReturnWidget(
      title: requestSuccessHeader,
      showBackLabel: false,
      paddingHorizontal: 16,
      body: buildBody(context),
    );
  }

  Widget buildBody(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.only(top: 12, bottom: 28),
      children: [
        buildSuccessIcon(),
        const SizedBox(height: 20),
        const Text(
          requestSuccessTitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: "Manrope",
            fontSize: 23,
            fontWeight: FontWeight.w800,
            color: _successText,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 10),
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 320),
            child: const Text(
              requestSuccessSubtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: "Manrope",
                fontSize: 14.5,
                height: 1.5,
                fontWeight: FontWeight.w400,
                color: _successGrey,
              ),
            ),
          ),
        ),
        const SizedBox(height: 26),
        buildDetailsCard(context),
        const SizedBox(height: 14),
        buildFeeNoteCard(context),
        const SizedBox(height: 14),
        buildTrackingCard(context),
        const SizedBox(height: 22),

        /// Démonstration : faire avancer le suivi
        if (completed < totalSteps) ...[
          ButtonWidget(
            name: requestSimulateNext,
            variant: ButtonVariant.outline,
            height: 48,
            radiusValue: 14,
            fontSize: 14.5,
            onPressed: simulateNextStep,
          ),
          const SizedBox(height: 12),
        ],
        ButtonWidget(
          name: publishBackHome,
          variant: ButtonVariant.light,
          height: 48,
          radiusValue: 14,
          fontSize: 14.5,
          onPressed: () => Goto(context, Routes.home),
        ),
      ],
    );
  }

  /// Cercle vert de confirmation
  Widget buildSuccessIcon() {
    return Center(
      child: Container(
        width: 78,
        height: 78,
        decoration: const BoxDecoration(
          color: successColor,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.check_rounded, size: 38, color: whiteColor),
      ),
    );
  }

  /// Carte récapitulative : N° de demande + état + détails
  Widget buildDetailsCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _successBorder, width: 1),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                requestRefPrefix.replaceAll("%s", reference),
                style: const TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 15.5,
                  fontWeight: FontWeight.w800,
                  color: _successText,
                ),
              ),
              const Spacer(),
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: _StatusBadge(label: statusLabel, color: statusColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(height: 1, color: dividerColor),
          const SizedBox(height: 12),
          _detailRow(requestRowService, service.name),
          _detailRow(requestRowDate, dateLine),
          _detailRow(requestRowPlace, placeLine),
          _detailRow(requestRowContact, contactLine),
          _detailRow(requestRowMessage, messageLine, isMessage: true),
        ],
      ),
    );
  }

  /// Ligne libellé / valeur du récapitulatif
  Widget _detailRow(String label, String value, {bool isMessage = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontFamily: "Manrope",
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              color: _successGrey,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              maxLines: isMessage ? 4 : 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: "Manrope",
                fontSize: isMessage ? 12.5 : 13.5,
                height: isMessage ? 1.4 : 1.3,
                fontWeight: isMessage ? FontWeight.w500 : FontWeight.w700,
                color: isMessage ? _successGrey : _successText,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Note tarifaire + règle de démonstration
  Widget buildFeeNoteCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: primaryLightColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            requestPayNote.replaceAll("%s", FormatFCFA(service.price)),
            style: const TextStyle(
              fontFamily: "Manrope",
              fontSize: 12.5,
              height: 1.55,
              fontWeight: FontWeight.w500,
              color: _successText,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            requestDemoRule,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: _successPrimary,
            ),
          ),
        ],
      ),
    );
  }

  /// Suivi de la demande : les 4 étapes
  Widget buildTrackingCard(BuildContext context) {
    final List<String> steps = _steps;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _successBorder, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            requestTrackingTitle,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 15.5,
              fontWeight: FontWeight.w800,
              color: _successText,
            ),
          ),
          const SizedBox(height: 16),
          for (int index = 0; index < steps.length; index++)
            _buildStep(label: steps[index], index: index, isLast: index == steps.length - 1),
        ],
      ),
    );
  }

  /// Une étape du suivi (pastille + libellé + connector)
  Widget _buildStep({
    required String label,
    required int index,
    required bool isLast,
  }) {
    final bool done = index < completed;
    final bool current = index == completed;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            /// Pastille d'étape
            Container(
              width: 21,
              height: 21,
              decoration: BoxDecoration(
                color: done ? successColor : whiteColor,
                shape: BoxShape.circle,
                border: done
                    ? null
                    : Border.all(
                        color: current ? primaryColor : borderColor,
                        width: current ? 2.5 : 2,
                      ),
                boxShadow: current
                    ? const [BoxShadow(color: shadowColor, blurRadius: 8, offset: Offset(0, 2))]
                    : null,
              ),
              child: done
                  ? const Icon(Icons.check_rounded, size: 13, color: whiteColor)
                  : null,
            ),

            /// Connector vers l'étape suivante
            if (!isLast)
              Container(
                width: 2.5,
                height: 26,
                color: done ? successColor : borderColor,
              ),
          ],
        ),
        const SizedBox(width: 13),
        Padding(
          padding: EdgeInsets.only(top: 2, bottom: isLast ? 0 : 12),
          child: Text(
            label,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 13.5,
              fontWeight: (done || current) ? FontWeight.w700 : FontWeight.w600,
              color: done
                  ? _successText
                  : current
                      ? primaryColor
                      : hintColor,
            ),
          ),
        ),
      ],
    );
  }
}

/// Badge d'état arrondi (« En attente du prestataire »...)
class _StatusBadge extends StatelessWidget {
  final String label;
  final Color color;

  const _StatusBadge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: "Manrope",
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}
