import 'dart:math';

import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Functions/FormatAmount.dart';
import 'package:bazar_deluxe_v3/base/Functions/FormattedDate.dart';
import 'package:bazar_deluxe_v3/blocs/orderBloc/order_store.dart';
import 'package:bazar_deluxe_v3/data/mocks/mockProducts.dart';
import 'package:bazar_deluxe_v3/models/orderModel.dart';
import 'package:bazar_deluxe_v3/models/productModel.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/buttonWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Chips/segmentedChoiceWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Images/productImageWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Loading/fullScreenLoadingWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Pages/pageReturnWidgets.dart';
import 'package:bazar_deluxe_v3/widgets/Price/priceTextWidget.dart';
import 'package:bazar_deluxe_v3/widgets/TextFields/textFieldWidget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

// ─── Palette de la maquette « Demander ce service » ─────────────────────────
// Alignée sur PublishPage pour un parcours secondaire harmonisé.
const Color _requestBorder = Color(0xFFE1E6EA);
const Color _requestText = Color(0xFF202833);
const Color _requestSecondaryText = Color(0xFF74808A);
const Color _requestPrimary = Color(0xFF16849A);
const Color _requestDisabled = Color(0xFFE4E9ED);

/// ─── Mixin de la page Demander ce service ──────────────────────────────────
/// États : formulaire → envoi (écran de loading) → confirmation/suivi.
mixin ServiceRequestPageMixin<T extends StatefulWidget> on State<T> {
  // ─── Variables ────────────────────────────────────────────────────────────

  /// Service demandé (identifiant reçu via les arguments de la route)
  ProductModel get service {
    final arguments = ModalRoute.of(context)?.settings.arguments;
    if (arguments is Map<String, dynamic> && arguments["productId"] != null) {
      return MockProducts.byId(arguments["productId"].toString());
    }
    return MockProducts.services.isNotEmpty
        ? MockProducts.services.first
        : MockProducts.list.first;
  }

  /// Indicatif téléphonique sélectionné
  String dialCode = "+228";

  /// Formulaire
  DateTime? date;
  String? slot;
  String? place;
  final TextEditingController dateController = TextEditingController();
  final TextEditingController districtController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  /// Vrai pendant l'écran « Envoi de la demande... »
  bool isSending = false;

  // ─── Functions ────────────────────────────────────────────────────────────

  void disposeControllers() {
    dateController.dispose();
    districtController.dispose();
    phoneController.dispose();
    messageController.dispose();
  }

  bool get isTogo => dialCode == "+228";

  /// Formulaire complet ?
  bool get isFormValid =>
      date != null &&
      slot != null &&
      place != null &&
      phoneController.text.trim().length >= 8 &&
      messageController.text.trim().length >= 10;

  void onSelectCountry(String label) {
    setState(() => dialCode = label.contains("+228") ? "+228" : "+229");
  }

  void onSelectSlot(String value) => setState(() => slot = value);

  void onSelectPlace(String value) => setState(() => place = value);

  /// Sélecteur de date du système (en français grâce aux localizations)
  Future<void> onPickDate() async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: date ?? now.add(const Duration(days: 1)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked != null && mounted) {
      setState(() {
        date = picked;
        dateController.text = FormattedDateToDDMMYYYY(picked);
      });
    }
  }

  /// Envoi de la demande : écran de loading puis confirmation.
  void onSend() {
    if (!isFormValid || isSending) return;
    setState(() => isSending = true);

    Future.delayed(const Duration(milliseconds: 1900), () {
      if (!mounted) return;
      goToSuccess();
    });
  }

  /// Ouvre la confirmation en retirant le formulaire de la pile :
  /// retour en arrière depuis la confirmation → fiche du service.
  /// La demande est aussi enregistrée dans « Mes commandes » (Activité).
  void goToSuccess() {
    final String reference = "${1000 + Random().nextInt(9000)}";

    orderStore.add(
      OrderModel(
        ref: reference,
        product: service,
        city: service.city,
        address: districtController.text.trim(),
        phone: phoneController.text.trim(),
        dialCode: dialCode,
        deliveryMode: place ?? "",
        date: date?.toIso8601String() ?? "",
        slot: slot ?? "",
        place: place ?? "",
        message: messageController.text.trim(),
        step: 1,
        createdAt: DateTime.now(),
      ),
    );

    Navigator.of(context).pushNamedAndRemoveUntil(
      Routes.serviceRequestSuccess,
      (route) =>
          route.isFirst || route.settings.name == Routes.productDetail,
      arguments: {
        "productId": service.id,
        "ref": reference,
        "date": date?.toIso8601String(),
        "slot": slot,
        "place": place,
        "district": districtController.text.trim(),
        "dialCode": dialCode,
        "phone": phoneController.text.trim(),
        "message": messageController.text.trim(),
      },
    );
  }

  // ─── Widgets ──────────────────────────────────────────────────────────────

  Widget buildPage(BuildContext context) {
    /// Pendant l'envoi : plein écran, sans retour possible
    if (isSending) return buildSending(context);

    return PageReturnWidget(
      title: requestTitle,
      showBackLabel: false,
      paddingHorizontal: 16,
      body: buildBody(context),
    );
  }

  /// Écran de chargement « Envoi de la demande... »
  Widget buildSending(BuildContext context) {
    return const FullScreenLoadingWidget(
      title: requestSending,
      hint: requestSendingHint,
    );
  }

  /// Formulaire complet (récapitulatif + champs + pied de page)
  Widget buildBody(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(top: 8, bottom: 16),
            children: [
              buildSummaryCard(context),
              const SizedBox(height: 22),

              /// Pays
              _fieldLabel(requestCountryLabel),
              SegmentedChoiceWidget(
                options: const [requestCountryTogo, requestCountryBenin],
                selected: isTogo ? requestCountryTogo : requestCountryBenin,
                onSelected: onSelectCountry,
              ),
              const SizedBox(height: 16),

              /// Date souhaitée
              _fieldLabel(requestDateLabel),
              TextFieldWidget(
                key: const ValueKey("requestDateField"),
                controller: dateController,
                hintText: requestDateHint,
                readOnly: true,
                onTap: onPickDate,
                suffix: const Icon(
                  Icons.calendar_today_rounded,
                  size: 18,
                  color: _requestPrimary,
                ),
                borderRadius: 14,
                fontSize: 14.5,
                hintSize: 14.5,
                contentPadding: 16,
                verticalMargin: 0,
              ),
              const SizedBox(height: 16),

              /// Créneau
              _fieldLabel(requestSlotLabel),
              SegmentedChoiceWidget(
                options: const [
                  requestSlotMorning,
                  requestSlotAfternoon,
                  requestSlotEvening,
                ],
                selected: slot,
                onSelected: onSelectSlot,
              ),
              const SizedBox(height: 16),

              /// Lieu de la prestation
              _fieldLabel(requestPlaceLabel),
              SegmentedChoiceWidget(
                options: const [
                  requestPlaceHome,
                  requestPlaceProvider,
                  requestPlaceRemote,
                ],
                selected: place,
                onSelected: onSelectPlace,
              ),
              const SizedBox(height: 16),

              /// Quartier ou repère
              TextFieldWidget(
                key: const ValueKey("requestDistrictField"),
                controller: districtController,
                hintText: requestDistrictHint,
                borderRadius: 14,
                fontSize: 14.5,
                hintSize: 14,
                contentPadding: 16,
                verticalMargin: 0,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 16),

              /// Téléphone de contact
              _fieldLabel(requestPhoneLabel),
              TextFieldWidget(
                key: const ValueKey("requestPhoneField"),
                controller: phoneController,
                hintText: isTogo ? requestPhoneHintTogo : requestPhoneHintBenin,
                keyboardType: TextInputType.phone,
                inputLength: 15,
                borderRadius: 14,
                fontSize: 14.5,
                hintSize: 14,
                contentPadding: 16,
                verticalMargin: 0,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 16),

              /// Votre demande
              _fieldLabel(requestMessageLabel),
              TextFieldWidget(
                key: const ValueKey("requestMessageField"),
                controller: messageController,
                hintText: requestMessageHint,
                minLine: 4,
                maxLine: 4,
                textHeight: 1.5,
                borderRadius: 14,
                fontSize: 14.5,
                hintSize: 14,
                contentPadding: 16,
                verticalMargin: 0,
                onChanged: (_) => setState(() {}),
              ),
            ],
          ),
        ),
        buildFooter(context),
      ],
    );
  }

  /// Récapitulatif de la prestation demandée
  Widget buildSummaryCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _requestBorder, width: 1),
      ),
      child: Row(
        children: [
          ProductImageWidget(
            category: service.category,
            image: service.image,
            width: 54,
            height: 54,
            iconSize: 26,
            borderRadius: BorderRadius.circular(12),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 14.5,
                    height: 1.3,
                    fontWeight: FontWeight.w700,
                    color: _requestText,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  service.sellerName,
                  style: const TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                    color: _requestSecondaryText,
                  ),
                ),
                const SizedBox(height: 4),
                PriceTextWidget(price: service.price, fontSize: 14.5),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Pied de page : note tarifaire + bouton d'envoi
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
              requestMissing,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: "Manrope",
                color: _requestSecondaryText,
                fontSize: 12,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 6),
          ],
          Text(
            requestFeeNote.replaceAll("%s", FormatFCFA(service.price)),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: "Manrope",
              color: _requestSecondaryText,
              fontSize: 11.5,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 10),
          ButtonWidget(
            name: requestSubmit,
            icon: Icons.send_rounded,
            height: 50,
            radiusValue: 14,
            fontSize: 15,
            disabledBackgroundColor: _requestDisabled,
            disabledForegroundColor: _requestSecondaryText,
            onPressed: valid ? onSend : null,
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
          color: _requestSecondaryText,
        ),
      ),
    );
  }
}
