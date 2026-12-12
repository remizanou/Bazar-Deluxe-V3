import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Functions/goTo.dart';
import 'package:bazar_deluxe_v3/data/mocks/mockAccountData.dart';
import 'package:bazar_deluxe_v3/pages/AuthPage/AuthFormMixin.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/buttonWidget.dart';
import 'package:bazar_deluxe_v3/widgets/TextFields/textFieldWidget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Mixin de l'écran « Créer un compte » ──────────────────────────────────
/// Formulaire : nom complet, pays d'inscription, méthode de création
/// (téléphone / e-mail), numéro, mot de passe et confirmation.
mixin RegisterPageMixin<T extends StatefulWidget> on State<T>, AuthFormMixin<T> {
  // ─── Variables ────────────────────────────────────────────────────────────

  final TextEditingController nameController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();

  // ─── Functions ────────────────────────────────────────────────────────────

  @override
  void disposeAuthControllers() {
    super.disposeAuthControllers();
    nameController.dispose();
    confirmController.dispose();
  }

  void goToLogin() => GotoReplaceReturn(context, Routes.login, null);

  /// Création du compte (prototype) : ouvre la session puis revient à l'onglet
  /// Compte, qui affiche alors « Mon profil ».
  void onRegister() {
    MockSession.login();
    Navigator.pop(context);
  }

  // ─── Widgets ──────────────────────────────────────────────────────────────

  Widget buildPage(BuildContext context) {
    return buildAuthPage(
      showBack: true,
      children: [
        const SizedBox(height: 10),
        buildAuthTitle(registerTitle, registerSubtitle),
        const SizedBox(height: 22),
        buildFormCard(child: buildForm(context)),
        const SizedBox(height: 18),
        buildAuthLink(
          question: registerHasAccount,
          action: registerSignIn,
          onTap: goToLogin,
        ),
        // const SizedBox(height: 14),
        // buildDemoNote(registerDemoNote),
      ],
    );
  }

  /// Formulaire de création de compte
  Widget buildForm(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        authFieldLabel(registerNameLabel),
        TextFieldWidget(
          controller: nameController,
          hintText: registerNameHint,
          borderRadius: 14,
          fontSize: 14.5,
          hintSize: 14.5,
          contentPadding: 16,
          verticalMargin: 0,
        ),
        const SizedBox(height: 16),

        /// Pays d'inscription
        authFieldLabel(registerCountryLabel),
        buildCountrySelector(),
        const SizedBox(height: 16),

        /// Méthode de création du compte
        authFieldLabel(registerMethodLabel),
        buildMethodSelector(),
        const SizedBox(height: 16),

        /// Numéro de téléphone ou adresse e-mail
        buildContactField(withCountry: false),
        if (isPhone) ...[
          const SizedBox(height: 8),
          const Text(
            registerOtpNote,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: subTextColor,
              height: 1.45,
            ),
          ),
        ],
        const SizedBox(height: 16),

        /// Mot de passe et confirmation
        buildPasswordField(
          controller: passwordController,
          hint: registerPasswordHint,
        ),
        const SizedBox(height: 16),
        buildPasswordField(
          controller: confirmController,
          label: registerConfirmLabel,
          hint: registerConfirmHint,
        ),
        const SizedBox(height: 16),
        const Text(
          registerTerms,
          style: TextStyle(
            fontFamily: "Manrope",
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: subTextColor,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 16),
        ButtonWidget(
          name: registerSubmit,
          height: 52,
          radiusValue: 14,
          fontSize: 15,
          onPressed: onRegister,
        ),
      ],
    );
  }
}
