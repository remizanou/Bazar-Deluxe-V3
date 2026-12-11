import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Functions/FormatAmount.dart';
import 'package:bazar_deluxe_v3/base/Functions/FormattedDate.dart';
import 'package:bazar_deluxe_v3/base/Functions/goTo.dart';
import 'package:bazar_deluxe_v3/blocs/orderBloc/order_store.dart';
import 'package:bazar_deluxe_v3/models/orderModel.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/buttonWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Pages/pageReturnWidgets.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

// ─── Palette du suivi de commande ────────────────────────────────────────────
const Color _orderBorder = Color(0xFFE1E6EA);
const Color _orderText = Color(0xFF202833);
const Color _orderGrey = Color(0xFF74808A);
const Color _orderPrimary = Color(0xFF16849A);

/// ─── Mixin de la page Suivi de commande ────────────────────────────────────
/// Lit la commande dans le store global (orderStore) : le suivi affiché est
/// donc toujours synchronisé avec l'onglet Activité (Mes commandes).
mixin OrderDetailPageMixin<T extends StatefulWidget> on State<T> {
  // ─── Variables ────────────────────────────────────────────────────────────

  /// Arguments de la route : {"ref", "fresh"}
  Map<String, dynamic> get _args {
    final arguments = ModalRoute.of(context)?.settings.arguments;
    return arguments is Map<String, dynamic> ? arguments : const {};
  }

  /// Référence numérique de la commande (« 5334 »)
  String get ref => (_args["ref"] ?? "").toString();

  /// Vrai juste après un paiement (en-tête « Commande confirmée ! »)
  bool get fresh => _args["fresh"] == true;

  /// Commande suivie
  OrderModel get order => orderStore.byRef(ref);

  // ─── Functions ────────────────────────────────────────────────────────────

  /// Passe à l'étape suivante du suivi (démonstration)
  void simulateNextStep() => orderStore.advance(ref);

  // ─── Valeurs affichées ────────────────────────────────────────────────────

  /// Couleur du badge d'état
  Color statusColor(OrderModel order) {
    if (order.isService) {
      switch (order.step) {
        case 1:
          return _orderPrimary;
        case 3:
          return warningColor;
        default:
          return successColor;
      }
    }
    return order.isCompleted ? successColor : _orderPrimary;
  }

  /// "vendredi 18 décembre · Matin"
  String dateLine(OrderModel order) {
    String label = requestDateHint;
    if (order.date.isNotEmpty) {
      final DateTime? parsed = DateTime.tryParse(order.date);
      label = parsed == null ? order.date : FormatDateFrenchLong(parsed);
    }
    return order.slot.isEmpty ? label : "$label · ${order.slot}";
  }

  /// "Chez moi · Tokoin"
  String placeLine(OrderModel order) {
    final String place = order.place.isEmpty ? "—" : order.place;
    return order.address.isEmpty ? place : "$place · ${order.address}";
  }

  // ─── Widgets ──────────────────────────────────────────────────────────────

  Widget buildPage(BuildContext context) {
    return PageReturnWidget(
      title: orderTrackingTitle,
      showBackLabel: false,
      paddingHorizontal: 16,
      body: buildBody(context),
    );
  }

  Widget buildBody(BuildContext context) {
    return ListenableBuilder(
      listenable: orderStore,
      builder: (context, _) {
        final OrderModel order = this.order;

        return ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(top: 12, bottom: 28),
          children: [
            if (fresh) ...[
              buildSuccessIcon(),
              const SizedBox(height: 20),
              const Text(
                orderConfirmedTitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                  color: _orderText,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                orderConfirmedSubtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 14.5,
                  height: 1.5,
                  fontWeight: FontWeight.w400,
                  color: _orderGrey,
                ),
              ),
              const SizedBox(height: 26),
            ],
            buildDetailsCard(order),
            const SizedBox(height: 14),

            /// Produit : code à remettre au livreur — Service : note tarifaire
            if (order.isService) ...[
              buildFeeNoteCard(order),
              const SizedBox(height: 14),
            ] else if (order.confirmationCode.isNotEmpty) ...[
              buildCodeCard(order),
              const SizedBox(height: 14),
            ],

            buildTrackingCard(order),
            const SizedBox(height: 22),

            /// Démonstration : faire avancer le suivi
            if (!order.isCompleted) ...[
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
      },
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

  /// Carte récapitulative : N° de commande + état + détails
  Widget buildDetailsCard(OrderModel order) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _orderBorder, width: 1),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                order.refLabel,
                style: const TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 15.5,
                  fontWeight: FontWeight.w800,
                  color: _orderText,
                ),
              ),
              const Spacer(),
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: _StatusBadge(
                    label: order.statusLabel,
                    color: statusColor(order),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(height: 1, color: dividerColor),
          const SizedBox(height: 12),
          if (order.isService) ...[
            _detailRow(requestRowService, order.product.name),
            _detailRow(requestRowDate, dateLine(order)),
            _detailRow(requestRowPlace, placeLine(order)),
            _detailRow(requestRowContact, order.contactLine),
            _detailRow(requestRowMessage, order.message, isMessage: true),
          ] else ...[
            _buildProductLines(order),
            const SizedBox(height: 14),
            Container(height: 1, color: dividerColor),
            const SizedBox(height: 12),
            _detailRow(orderRowAddress, order.address),
            _detailRow(orderRowPayment, order.paymentLabel),
            _detailRow(requestRowContact, order.contactLine),
          ],
        ],
      ),
    );
  }

  /// Produit : articles achetés + ville puis total
  Widget _buildProductLines(OrderModel order) {
    final String cityLine = order.city.isEmpty
        ? order.deliveryMode
        : "${order.deliveryMode} · ${order.city}";

    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                "${order.quantity} × ${order.product.name}",
                style: const TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 13.5,
                  height: 1.35,
                  fontWeight: FontWeight.w700,
                  color: _orderText,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              "${FormatFCFA(order.subtotal)} FCFA",
              style: const TextStyle(
                fontFamily: "Manrope",
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: _orderText,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            cityLine,
            style: const TextStyle(
              fontFamily: "Manrope",
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: _orderGrey,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              orderTotalLabel,
              style: TextStyle(
                fontFamily: "Manrope",
                fontSize: 14.5,
                fontWeight: FontWeight.w800,
                color: _orderText,
              ),
            ),
            Text(
              "${FormatFCFA(order.total)} FCFA",
              style: const TextStyle(
                fontFamily: "Manrope",
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: _orderPrimary,
              ),
            ),
          ],
        ),
      ],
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
              color: _orderGrey,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              value.isEmpty ? "—" : value,
              textAlign: TextAlign.right,
              maxLines: isMessage ? 4 : 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: "Manrope",
                fontSize: isMessage ? 12.5 : 13.5,
                height: isMessage ? 1.4 : 1.3,
                fontWeight: isMessage ? FontWeight.w500 : FontWeight.w700,
                color: isMessage ? _orderGrey : _orderText,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Note tarifaire + règle de démonstration (demandes de service)
  Widget buildFeeNoteCard(OrderModel order) {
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
            requestPayNote.replaceAll("%s", FormatFCFA(order.product.price)),
            style: const TextStyle(
              fontFamily: "Manrope",
              fontSize: 12.5,
              height: 1.55,
              fontWeight: FontWeight.w500,
              color: _orderText,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            requestDemoRule,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: _orderPrimary,
            ),
          ),
        ],
      ),
    );
  }

  /// Code à 4 chiffres remis au livreur (achats produits)
  Widget buildCodeCard(OrderModel order) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _orderBorder, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            orderCodeTitle,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 15.5,
              fontWeight: FontWeight.w800,
              color: _orderText,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            order.confirmationCode,
            style: const TextStyle(
              fontFamily: "Manrope",
              fontSize: 30,
              fontWeight: FontWeight.w800,
              letterSpacing: 8,
              color: _orderPrimary,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            orderCodeHint,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 12.5,
              height: 1.45,
              fontWeight: FontWeight.w500,
              color: _orderGrey,
            ),
          ),
        ],
      ),
    );
  }

  /// Suivi de la commande : toutes les étapes
  Widget buildTrackingCard(OrderModel order) {
    final List<String> steps = order.steps;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _orderBorder, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            order.isService ? requestTrackingTitle : orderTrackingStepsTitle,
            style: const TextStyle(
              fontFamily: "Manrope",
              fontSize: 15.5,
              fontWeight: FontWeight.w800,
              color: _orderText,
            ),
          ),
          const SizedBox(height: 16),
          for (int index = 0; index < steps.length; index++)
            _buildStep(
              order: order,
              label: steps[index],
              index: index,
              isLast: index == steps.length - 1,
            ),
        ],
      ),
    );
  }

  /// Une étape du suivi (pastille + libellé + connector)
  Widget _buildStep({
    required OrderModel order,
    required String label,
    required int index,
    required bool isLast,
  }) {
    final bool done = index < order.step;
    final bool current = index == order.step;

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
                        color: current ? _orderPrimary : borderColor,
                        width: current ? 2.5 : 2,
                      ),
                boxShadow: current
                    ? const [
                        BoxShadow(
                          color: shadowColor,
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ]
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
                  ? _orderText
                  : current
                      ? _orderPrimary
                      : hintColor,
            ),
          ),
        ),
      ],
    );
  }
}

/// Badge d'état arrondi (« Commande reçue », « Prestation planifiée »…)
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
