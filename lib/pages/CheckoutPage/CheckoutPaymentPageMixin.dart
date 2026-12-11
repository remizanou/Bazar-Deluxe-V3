import 'dart:math';

import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Functions/FormatAmount.dart';
import 'package:bazar_deluxe_v3/blocs/orderBloc/order_store.dart';
import 'package:bazar_deluxe_v3/data/mocks/mockProducts.dart';
import 'package:bazar_deluxe_v3/models/orderModel.dart';
import 'package:bazar_deluxe_v3/models/productModel.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/buttonWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Cards/selectableOptionWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Chips/segmentedChoiceWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Loading/fullScreenLoadingWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Pages/pageReturnWidgets.dart';
import 'package:bazar_deluxe_v3/widgets/Steps/checkoutStepBarWidget.dart';
import 'package:bazar_deluxe_v3/widgets/TextFields/textFieldWidget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

// ─── Palette du parcours d'achat ─────────────────────────────────────────────
const Color _paymentBorder = Color(0xFFE1E6EA);
const Color _paymentText = Color(0xFF202833);
const Color _paymentSecondary = Color(0xFF74808A);
const Color _paymentPrimary = Color(0xFF16849A);
const Color _paymentDisabled = Color(0xFFE4E9ED);

/// ─── Mixin de la page Paiement ─────────────────────────────────────────────
/// Étape 2 du parcours d'achat : choix du moyen de paiement, récapitulatif,
/// puis « Payer » → écran de traitement → confirmation (OrderDetailPage).
mixin CheckoutPaymentPageMixin<T extends StatefulWidget> on State<T> {
  // ─── Variables ────────────────────────────────────────────────────────────

  /// Arguments reçus depuis la page Livraison
  Map<String, dynamic> get _args {
    final arguments = ModalRoute.of(context)?.settings.arguments;
    return arguments is Map<String, dynamic> ? arguments : const {};
  }

  /// Article acheté
  ProductModel get product =>
      MockProducts.byId((_args["productId"] ?? "").toString());

  int get quantity {
    final value = _args["quantity"];
    return (value is int && value > 0) ? value : 1;
  }

  String get city => (_args["city"] ?? "").toString();
  String get address => (_args["address"] ?? "").toString();
  String get phone => (_args["phone"] ?? "").toString();
  String get dialCode => (_args["dialCode"] ?? "+228").toString();
  String get deliveryMode => (_args["deliveryMode"] ?? deliveryHome).toString();
  String get note => (_args["note"] ?? "").toString();

  int get deliveryFee {
    final value = _args["deliveryFee"];
    return value is int ? value : 0;
  }

  /// Montants
  int get subtotal => product.price * quantity;
  int get total => subtotal + deliveryFee;

  /// Moyen de paiement choisi (Mobile Money par défaut, comme la maquette)
  String paymentMethod = paymentOptionMobile;

  /// Opérateur Mobile Money
  String mobileOperator = paymentOperatorTMoney;

  /// Numéro Mobile Money saisi
  final TextEditingController numberController = TextEditingController();

  /// Vrai pendant l'écran « Traitement du paiement... »
  bool isPaying = false;

  // ─── Functions ────────────────────────────────────────────────────────────

  void disposeControllers() => numberController.dispose();

  bool get isMobileMoney => paymentMethod == paymentOptionMobile;

  bool get isTMoney => mobileOperator == paymentOperatorTMoney;

  /// Moyen de paiement enregistré sur la commande
  String get paymentLabel {
    switch (paymentMethod) {
      case paymentOptionMobile:
        return mobileOperator;
      case paymentOptionWallet:
        return paymentOptionWallet;
      default:
        return paymentOptionCod;
    }
  }

  /// Numéro renseigné pour un paiement Mobile Money ?
  bool get isFormValid =>
      !isMobileMoney || numberController.text.trim().length >= 8;

  void onSelectPayment(String value) => setState(() => paymentMethod = value);

  void onSelectOperator(String value) => setState(() => mobileOperator = value);

  /// Portefeuille à solde nul : retour discret
  void onWalletTap() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text(paymentWalletDisabled)));
  }

  /// Paiement : écran de traitement puis confirmation de la commande.
  void onPay() {
    if (!isFormValid || isPaying) return;
    setState(() => isPaying = true);

    Future.delayed(const Duration(milliseconds: 1900), () {
      if (!mounted) return;
      goToTracking();
    });
  }

  /// Enregistre la commande puis ouvre le suivi (retire livraison/paiement
  /// de la pile : retour depuis le suivi → fiche du produit).
  void goToTracking() {
    final String reference = "${1000 + Random().nextInt(9000)}";
    final String code = "${1000 + Random().nextInt(9000)}";
    final bool paidNow = paymentMethod != paymentOptionCod;

    orderStore.add(
      OrderModel(
        ref: reference,
        product: product,
        quantity: quantity,
        deliveryFee: deliveryFee,
        paymentLabel: paymentLabel,
        city: city,
        address: address,
        phone: phone,
        dialCode: dialCode,
        deliveryMode: deliveryMode,
        note: note,
        confirmationCode: code,
        step: paidNow ? 2 : 1,
        createdAt: DateTime.now(),
      ),
    );

    Navigator.of(context).pushNamedAndRemoveUntil(
      Routes.orderDetail,
      (route) =>
          route.isFirst || route.settings.name == Routes.productDetail,
      arguments: {"ref": reference, "fresh": true},
    );
  }

  // ─── Widgets ──────────────────────────────────────────────────────────────

  Widget buildPage(BuildContext context) {
    /// Pendant le paiement : plein écran, sans retour possible
    if (isPaying) {
      return FullScreenLoadingWidget(
        title: paymentSending,
        hint: paymentSendingHint,
      );
    }

    return PageReturnWidget(
      title: paymentTitle,
      showBackLabel: false,
      paddingHorizontal: 16,
      body: buildBody(context),
    );
  }

  Widget buildBody(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(top: 4, bottom: 16),
            children: [
              const CheckoutStepBarWidget(current: 1),

              /// Paiement à la livraison
              SelectableOptionWidget(
                title: paymentOptionCod,
                subtitle: paymentOptionCodSub,
                icon: Icons.payments_rounded,
                iconColor: successColor,
                selected: paymentMethod == paymentOptionCod,
                onTap: () => onSelectPayment(paymentOptionCod),
              ),
              const SizedBox(height: 10),

              /// Mobile Money
              SelectableOptionWidget(
                title: paymentOptionMobile,
                subtitle: paymentOptionMobileSub,
                icon: Icons.smartphone_rounded,
                iconColor: primaryColor,
                selected: paymentMethod == paymentOptionMobile,
                onTap: () => onSelectPayment(paymentOptionMobile),
              ),

              /// Opérateur + numéro (uniquement Mobile Money)
              if (isMobileMoney) ...[
                const SizedBox(height: 16),
                SegmentedChoiceWidget(
                  options: const [
                    paymentOperatorTMoney,
                    paymentOperatorFlooz,
                  ],
                  selected: mobileOperator,
                  onSelected: onSelectOperator,
                ),
                const SizedBox(height: 16),
                _fieldLabel(
                  isTMoney ? paymentNumberLabelTMoney : paymentNumberLabelFlooz,
                ),
                TextFieldWidget(
                  key: const ValueKey("paymentNumberField"),
                  controller: numberController,
                  hintText: paymentNumberHint,
                  keyboardType: TextInputType.phone,
                  inputLength: 15,
                  borderRadius: 14,
                  fontSize: 14.5,
                  hintSize: 14,
                  contentPadding: 16,
                  verticalMargin: 0,
                  onChanged: (_) => setState(() {}),
                ),
              ],
              const SizedBox(height: 10),

              /// Portefeuille Bazar Deluxe (solde nul)
              SelectableOptionWidget(
                title: paymentOptionWallet,
                subtitle: paymentOptionWalletSub,
                icon: Icons.account_balance_wallet_rounded,
                iconColor: errorColor,
                selected: paymentMethod == paymentOptionWallet,
                onTap: onWalletTap,
              ),
              const SizedBox(height: 16),

              /// Récapitulatif des montants
              buildSummaryCard(context),
              const SizedBox(height: 12),
              const Text(
                paymentPrototypeNote,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: _paymentSecondary,
                ),
              ),
            ],
          ),
        ),
        buildFooter(context),
      ],
    );
  }

  /// Carte : sous-total, livraison, total
  Widget buildSummaryCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _paymentBorder, width: 1),
      ),
      child: Column(
        children: [
          _summaryRow(paymentSubtotal, FormatFCFA(subtotal)),
          const SizedBox(height: 10),
          _summaryRow(paymentShipping, FormatFCFA(deliveryFee)),
          const SizedBox(height: 12),
          Container(height: 1, color: dividerColor),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                paymentTotal,
                style: TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                  color: _paymentText,
                ),
              ),
              Text(
                "${FormatFCFA(total)} FCFA",
                style: const TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: _paymentPrimary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Ligne libellé / valeur du récapitulatif
  Widget _summaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: "Manrope",
            fontSize: 13.5,
            fontWeight: FontWeight.w500,
            color: _paymentSecondary,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontFamily: "Manrope",
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
            color: _paymentText,
          ),
        ),
      ],
    );
  }

  /// Pied de page : bouton de paiement
  Widget buildFooter(BuildContext context) {
    final bool valid = isFormValid;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!valid) ...[
            Text(
              paymentMissing,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: "Manrope",
                color: _paymentSecondary,
                fontSize: 12,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 8),
          ],
          ButtonWidget(
            name: paymentPay.replaceAll("%s", FormatFCFA(total)),
            icon: Icons.lock_outline_rounded,
            height: 50,
            radiusValue: 14,
            fontSize: 15,
            disabledBackgroundColor: _paymentDisabled,
            disabledForegroundColor: _paymentSecondary,
            onPressed: valid ? onPay : null,
          ),
        ],
      ),
    );
  }

  // ─── Helpers ──────────────────────────────────────────────────────────────

  /// Libellé de champ (style des formulaires de l'application)
  Widget _fieldLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: "Manrope",
          fontSize: 13.5,
          fontWeight: FontWeight.w600,
          color: _paymentSecondary,
        ),
      ),
    );
  }
}
