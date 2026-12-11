import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Functions/FormatAmount.dart';
import 'package:bazar_deluxe_v3/base/Functions/goTo.dart';
import 'package:bazar_deluxe_v3/data/mocks/mockProducts.dart';
import 'package:bazar_deluxe_v3/models/productModel.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/buttonWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Cards/selectableOptionWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Chips/segmentedChoiceWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Pages/pageReturnWidgets.dart';
import 'package:bazar_deluxe_v3/widgets/Steps/checkoutStepBarWidget.dart';
import 'package:bazar_deluxe_v3/widgets/TextFields/textFieldWidget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

// ─── Palette du parcours d'achat ─────────────────────────────────────────────
const Color _deliveryBorder = Color(0xFFE1E6EA);
const Color _deliveryText = Color(0xFF202833);
const Color _deliverySecondary = Color(0xFF74808A);
const Color _deliveryPrimary = Color(0xFF16849A);
const Color _deliveryDisabled = Color(0xFFE4E9ED);

/// Frais des deux modes de livraison (maquette)
const int _homeFee = 1000;
const int _relayFee = 500;

/// ─── Mixin de la page Livraison ────────────────────────────────────────────
/// Étape 1 du parcours d'achat : coordonnées de livraison, mode de livraison
/// puis passage au paiement (CheckoutPaymentPage).
mixin CheckoutDeliveryPageMixin<T extends StatefulWidget> on State<T> {
  // ─── Variables ────────────────────────────────────────────────────────────

  /// Arguments de la route : {"productId", "quantity"}
  Map<String, dynamic> get _args {
    final arguments = ModalRoute.of(context)?.settings.arguments;
    return arguments is Map<String, dynamic> ? arguments : const {};
  }

  /// Article acheté
  ProductModel get product =>
      MockProducts.byId((_args["productId"] ?? "").toString());

  /// Quantité choisie sur la fiche détail
  int get quantity {
    final value = _args["quantity"];
    return (value is int && value > 0) ? value : 1;
  }

  /// Sous-total articles
  int get subtotal => product.price * quantity;

  /// Indicatif téléphonique sélectionné
  String dialCode = "+228";

  /// Ville choisie (Lomé par défaut)
  String? city = "Lomé";

  /// Mode de livraison et frais associés
  String deliveryMode = deliveryHome;
  int deliveryFee = _homeFee;

  final TextEditingController addressController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController noteController = TextEditingController();

  // ─── Functions ────────────────────────────────────────────────────────────

  void disposeControllers() {
    addressController.dispose();
    phoneController.dispose();
    noteController.dispose();
  }

  bool get isTogo => dialCode == "+228";

  /// Villes proposées selon le pays
  List<String> get cities => isTogo
      ? const ["Lomé", "Kara", "Atakpamé", "Kpalimé", "Tsévié", "Aného"]
      : const ["Cotonou", "Porto-Novo", "Parakou", "Abomey-Calavi", "Natitingou"];

  /// Adresse et téléphone renseignés ?
  bool get isFormValid =>
      addressController.text.trim().length >= 5 &&
      phoneController.text.trim().length >= 8;

  /// Total à payer (articles + livraison)
  int get total => subtotal + deliveryFee;

  void onSelectCountry(String label) {
    setState(() {
      dialCode = label.contains("+228") ? "+228" : "+229";
      city = cities.first;
    });
  }

  void onSelectDeliveryMode(String mode) {
    setState(() {
      deliveryMode = mode;
      deliveryFee = mode == deliveryHome ? _homeFee : _relayFee;
    });
  }

  /// Sélecteur de ville (feuille arrondie en bas de l'écran)
  Future<void> onPickCity() async {
    final String? selected = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: whiteColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 20, 20, 8),
              child: Text(
                deliveryCityLabel,
                style: TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: _deliveryText,
                ),
              ),
            ),
            for (final option in cities)
              ListTile(
                onTap: () => Navigator.pop(sheetContext, option),
                title: Text(
                  option,
                  style: const TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: _deliveryText,
                  ),
                ),
                trailing: option == city
                    ? const Icon(Icons.check_rounded, size: 20, color: _deliveryPrimary)
                    : null,
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );

    if (selected != null && mounted) setState(() => city = selected);
  }

  /// Remplit l'adresse avec la position détectée (démonstration)
  void onUseMyPosition() {
    setState(() => addressController.text = deliveryGeoFound);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text(deliveryGeoFound)));
  }

  /// Ouvre l'étape « Paiement » avec les coordonnées saisies
  void onContinue() {
    if (!isFormValid) return;
    GotoReturn(context, Routes.checkoutPayment, {
      "productId": product.id,
      "quantity": quantity,
      "city": city ?? "",
      "address": addressController.text.trim(),
      "phone": phoneController.text.trim(),
      "dialCode": dialCode,
      "deliveryMode": deliveryMode,
      "deliveryFee": deliveryFee,
      "note": noteController.text.trim(),
    });
  }

  // ─── Widgets ──────────────────────────────────────────────────────────────

  Widget buildPage(BuildContext context) {
    return PageReturnWidget(
      title: deliveryTitle,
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
              const CheckoutStepBarWidget(current: 0),

              /// Pays
              _fieldLabel(deliveryCountryLabel),
              SegmentedChoiceWidget(
                options: const [requestCountryTogo, requestCountryBenin],
                selected: isTogo ? requestCountryTogo : requestCountryBenin,
                onSelected: onSelectCountry,
              ),
              const SizedBox(height: 16),

              /// Ville
              _fieldLabel(deliveryCityLabel),
              buildCityField(context),
              const SizedBox(height: 16),

              /// Adresse de livraison
              _fieldLabel(deliveryAddressLabel),
              TextFieldWidget(
                key: const ValueKey("checkoutAddressField"),
                controller: addressController,
                hintText: deliveryAddressHint,
                borderRadius: 14,
                fontSize: 14.5,
                hintSize: 14,
                contentPadding: 16,
                verticalMargin: 0,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 12),
              ButtonWidget(
                name: deliveryGeoAction,
                icon: Icons.my_location_rounded,
                variant: ButtonVariant.outline,
                height: 42,
                radiusValue: 12,
                fontSize: 13.5,
                expand: false,
                onPressed: onUseMyPosition,
              ),
              const SizedBox(height: 16),

              /// Téléphone du destinataire
              _fieldLabel(deliveryPhoneLabel),
              TextFieldWidget(
                key: const ValueKey("checkoutPhoneField"),
                controller: phoneController,
                hintText: deliveryPhoneHint,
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

              /// Mode de livraison
              _fieldLabel(deliveryModeLabel),
              SelectableOptionWidget(
                title: deliveryHome,
                subtitle: deliveryHomeDelay,
                price: "${FormatFCFA(_homeFee)} FCFA",
                icon: Icons.delivery_dining_rounded,
                iconColor: errorColor,
                selected: deliveryMode == deliveryHome,
                onTap: () => onSelectDeliveryMode(deliveryHome),
              ),
              const SizedBox(height: 10),
              SelectableOptionWidget(
                title: deliveryRelay,
                subtitle: deliveryRelayHint,
                price: "${FormatFCFA(_relayFee)} FCFA",
                icon: Icons.storefront_rounded,
                iconColor: secondaryColor,
                selected: deliveryMode == deliveryRelay,
                onTap: () => onSelectDeliveryMode(deliveryRelay),
              ),
              const SizedBox(height: 16),

              /// Note pour le livreur
              TextFieldWidget(
                key: const ValueKey("deliveryNoteField"),
                controller: noteController,
                hintText: deliveryNoteHint,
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

  /// Sélecteur de ville (champ cliquable)
  Widget buildCityField(BuildContext context) {
    return InkWell(
      onTap: onPickCity,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _deliveryBorder, width: 1),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                city ?? deliveryCityHint,
                style: TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 14.5,
                  fontWeight: city == null ? FontWeight.w500 : FontWeight.w600,
                  color: city == null ? _deliverySecondary : _deliveryText,
                ),
              ),
            ),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 22,
              color: _deliveryPrimary,
            ),
          ],
        ),
      ),
    );
  }

  /// Pied de page : total + passage au paiement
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
              deliveryMissing,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: "Manrope",
                color: _deliverySecondary,
                fontSize: 12,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 8),
          ],
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
            decoration: BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _deliveryBorder, width: 1),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  deliveryTotalLabel,
                  style: TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _deliverySecondary,
                  ),
                ),
                Text(
                  "${FormatFCFA(total)} FCFA",
                  style: const TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: _deliveryText,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          ButtonWidget(
            name: deliveryContinue,
            icon: Icons.arrow_forward_rounded,
            height: 50,
            radiusValue: 14,
            fontSize: 15,
            disabledBackgroundColor: _deliveryDisabled,
            disabledForegroundColor: _deliverySecondary,
            onPressed: valid ? onContinue : null,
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
          color: _deliverySecondary,
        ),
      ),
    );
  }
}
