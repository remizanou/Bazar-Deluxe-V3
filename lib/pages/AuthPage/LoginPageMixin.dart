import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Functions/goTo.dart';
import 'package:bazar_deluxe_v3/data/mocks/mockAccountData.dart';
import 'package:bazar_deluxe_v3/pages/AuthPage/AuthFormMixin.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/buttonWidget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Mixin de l'écran « Se connecter » ─────────────────────────────────────
/// En-tête de marque (avec pastille « Espace sécurisé »), logo, titre, puis
/// formulaire : méthode (téléphone / e-mail), pays et indicatif, numéro,
/// mot de passe et lien « Mot de passe oublié ? ».
mixin LoginPageMixin<T extends StatefulWidget> on State<T>, AuthFormMixin<T> {
  // ─── Functions ────────────────────────────────────────────────────────────

  void goToRegister() => GotoReplaceReturn(context, Routes.register, null);

  void goToRecover() => GotoReturn(context, Routes.recoverAccount, null);

  /// Connexion (prototype) : ouvre la session puis revient à l'onglet Compte,
  /// qui affiche alors « Mon profil ».
  void onLogin() {
    MockSession.login();
    Navigator.pop(context);
  }

  // ─── Widgets ──────────────────────────────────────────────────────────────

  Widget buildPage(BuildContext context) {
    return buildAuthPage(
      showBack: true,
      badge: authSecureBadge,
      children: [
        const SizedBox(height: 10),
        buildAuthTitle(loginTitle, loginSubtitle, showLogo: true),
        const SizedBox(height: 22),
        buildFormCard(child: buildForm(context)),
        const SizedBox(height: 18),
        buildAuthLink(
          question: loginNoAccount,
          action: loginCreateAccount,
          onTap: goToRegister,
        ),
        // const SizedBox(height: 14),
        // buildDemoNote(loginDemoNote),
      ],
    );
  }

  /// Formulaire de connexion
  Widget buildForm(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildMethodSelector(),
        const SizedBox(height: 16),
        buildContactField(),
        const SizedBox(height: 16),
        buildPasswordField(controller: passwordController),
        const SizedBox(height: 2),
        Align(
          alignment: Alignment.centerRight,
          child: GestureDetector(
            onTap: goToRecover,
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 6, horizontal: 2),
              child: Text(
                authForgotPassword,
                style: TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: primaryColor,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        ButtonWidget(
          name: loginSubmit,
          height: 52,
          radiusValue: 14,
          fontSize: 15,
          onPressed: onLogin,
        ),
        const SizedBox(height: 12),
        const Text(
          loginNote,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: "Manrope",
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
            color: subTextColor,
            height: 1.45,
          ),
        ),
      ],
    );
  }
}
