import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/enums.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/data/mocks/mockAuthData.dart';
import 'package:bazar_deluxe_v3/widgets/Chips/segmentedChoiceWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Headers/brandAuthHeaderWidget.dart';
import 'package:bazar_deluxe_v3/widgets/TextFields/textFieldWidget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Partie commune des formulaires d'authentification ─────────────────────
/// Connexion, création de compte et récupération partagent : l'en-tête de
/// marque, le titre, le choix de la méthode (téléphone / e-mail), le pays
/// d'indicatif et les champs associés.
mixin AuthFormMixin<T extends StatefulWidget> on State<T> {
  // ─── Variables ────────────────────────────────────────────────────────────

  /// Méthode d'authentification sélectionnée
  AuthMethod method = AuthMethod.phone;

  /// Pays et indicatif sélectionnés
  AuthCountry country = MockAuthData.defaultCountry;

  /// Champs de saisie communs
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // ─── Functions ────────────────────────────────────────────────────────────

  void disposeAuthControllers() {
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  bool get isPhone => method == AuthMethod.phone;

  /// Message de démonstration (prototype, sans serveur)
  void showAuthDemoMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void onSelectMethod(String label) =>
      setState(() => method = AuthMethod.fromLabel(label));

  void onSelectCountry(String label) =>
      setState(() => country = MockAuthData.countryByLabel(label));

  // ─── Widgets ──────────────────────────────────────────────────────────────

  /// Page d'authentification : en-tête de marque fixe + contenu défilant
  Widget buildAuthPage({
    required bool showBack,
    String? badge,
    required List<Widget> children,
  }) {
    return Scaffold(
      backgroundColor: bgColor,
      // SafeArea à l'intérieur du Scaffold (mode Edge-to-Edge) : le fond de la
      // page s'étend derrière la barre d'état, le contenu reste en dessous.
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
              child: BrandAuthHeaderWidget(showBack: showBack, badge: badge),
            ),
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 24),
                children: children,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Logo centré + titre + sous-titre de l'écran
  Widget buildAuthTitle(String title, String subtitle, {bool showLogo = false}) {
    return Column(
      children: [
        if (showLogo) ...[
          const BrandLogoWidget(size: 76),
          const SizedBox(height: 18),
        ],
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: "Manrope",
            fontSize: 26,
            fontWeight: FontWeight.w800,
            color: textColor,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: "Manrope",
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: subTextColor,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  /// Carte blanche qui regroupe le formulaire
  Widget buildFormCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: child,
    );
  }

  /// Libellé de champ (style des formulaires de l'application)
  Widget authFieldLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: "Manrope",
          fontSize: 13.5,
          fontWeight: FontWeight.w700,
          color: subTextColor,
        ),
      ),
    );
  }

  /// Sélecteur de méthode : Téléphone / E-mail
  Widget buildMethodSelector() {
    return SegmentedChoiceWidget(
      options: [for (final item in AuthMethod.values) item.label],
      selected: method.label,
      onSelected: onSelectMethod,
    );
  }

  /// Sélecteur de pays : Togo +228 / Bénin +229
  Widget buildCountrySelector() {
    return SegmentedChoiceWidget(
      options: [for (final item in MockAuthData.countries) item.label],
      selected: country.label,
      onSelected: onSelectCountry,
    );
  }

  /// Note « Indicatif sélectionné : +228... »
  Widget buildPhoneHelper() {
    return Text(
      authPhoneHelper.replaceAll("%s", country.dialCode),
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontFamily: "Manrope",
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: subTextColor,
        height: 1.45,
      ),
    );
  }

  /// Champ contact : numéro de téléphone (avec pays) ou adresse e-mail
  ///
  /// [withCountry] affiche le sélecteur « Pays / indicatif » juste au-dessus du
  /// numéro (connexion / récupération). L'inscription l'affiche ailleurs.
  Widget buildContactField({bool withCountry = true, String? countryLabel}) {
    if (!isPhone) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          authFieldLabel(authEmailLabel),
          TextFieldWidget(
            controller: emailController,
            hintText: authEmailHint,
            keyboardType: TextInputType.emailAddress,
            borderRadius: 14,
            fontSize: 14.5,
            hintSize: 14.5,
            contentPadding: 16,
            verticalMargin: 0,
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (withCountry) ...[
          authFieldLabel(countryLabel ?? authCountryLabel),
          buildCountrySelector(),
          const SizedBox(height: 16),
        ],
        authFieldLabel(authPhoneLabel),
        TextFieldWidget(
          controller: phoneController,
          hintText: authPhoneHint,
          keyboardType: TextInputType.phone,
          inputLength: 20,
          borderRadius: 14,
          fontSize: 14.5,
          hintSize: 14.5,
          contentPadding: 16,
          verticalMargin: 0,
        ),
        const SizedBox(height: 10),
        buildPhoneHelper(),
      ],
    );
  }

  /// Champ mot de passe (contrôleur et libellé paramétrables)
  Widget buildPasswordField({
    required TextEditingController controller,
    String? label,
    String? hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        authFieldLabel(label ?? authPasswordLabel),
        TextFieldWidget(
          controller: controller,
          hintText: hint ?? authPasswordHint,
          obscureText: true,
          borderRadius: 14,
          fontSize: 14.5,
          hintSize: 14.5,
          contentPadding: 16,
          verticalMargin: 0,
        ),
      ],
    );
  }

  /// Lien de bas de carte : « question ? Action »
  Widget buildAuthLink({
    required String question,
    required String action,
    required VoidCallback onTap,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Text(
            question,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: "Manrope",
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              color: subTextColor,
            ),
          ),
        ),
        const SizedBox(width: 5),
        GestureDetector(
          onTap: onTap,
          child: Text(
            action,
            style: const TextStyle(
              fontFamily: "Manrope",
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
              color: primaryColor,
            ),
          ),
        ),
      ],
    );
  }

  /// Note de bas de page (prototype de démonstration)
  Widget buildDemoNote(String text) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontFamily: "Manrope",
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: subTextColor,
        height: 1.4,
      ),
    );
  }
}
