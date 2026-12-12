import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Functions/goTo.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/buttonWidget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Palette de l'onglet Profil (état visiteur) ─────────────────────────────
/// Bleu de l'avatar de la carte d'accueil (maquette « Mon profil »).
const Color _profileAvatarIcon = Color(0xFF4C9BD1);

/// ─── Mixin de la page Profil (onglet 3 du BottomNavBar) ────────────────────
/// État visiteur : carte d'accueil, boutons « Se connecter » / « Créer un
/// compte » et rappel « Un compte, deux espaces ».
///
/// Les écrans de connexion, d'inscription et de récupération de compte sont
/// ouverts en pages avec retour (GotoReturn).
mixin AccountPageMixin<T extends StatefulWidget> on State<T> {
  // ─── Functions ────────────────────────────────────────────────────────────

  /// Ouvre l'écran « Se connecter »
  void goToLogin() => GotoReturn(context, Routes.login, null);

  /// Ouvre l'écran « Créer un compte »
  void goToRegister() => GotoReturn(context, Routes.register, null);

  // ─── Widgets ──────────────────────────────────────────────────────────────

  Widget buildBody(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 14),
          child: Text(
            profileTitle,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: textColor,
              letterSpacing: -0.4,
            ),
          ),
        ),
        buildWelcomeCard(context),
        const SizedBox(height: 16),
        buildAuthActions(context),
        const SizedBox(height: 16),
        buildDualSpaceCard(context),
      ],
    );
  }

  /// Carte d'accueil visiteur : logo, titre et sous-titre
  Widget buildWelcomeCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 26),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [primaryLightColor, whiteColor],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Container(
            width: 74,
            height: 74,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: publishGradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Icon(
              Icons.person_rounded,
              size: 40,
              color: _profileAvatarIcon,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            profileWelcomeTitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: textColor,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 9),
          const Text(
            profileWelcomeSubtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              color: subTextColor,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  /// Boutons « Se connecter » et « Créer un compte »
  Widget buildAuthActions(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Column(
        children: [
          ButtonWidget(
            name: profileLoginAction,
            height: 52,
            radiusValue: 14,
            fontSize: 15.5,
            onPressed: goToLogin,
          ),
          const SizedBox(height: 12),
          ButtonWidget(
            name: profileRegisterAction,
            variant: ButtonVariant.light,
            height: 52,
            radiusValue: 14,
            fontSize: 15.5,
            onPressed: goToRegister,
          ),
        ],
      ),
    );
  }

  /// Rappel « Un compte, deux espaces »
  Widget buildDualSpaceCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            profileDualSpaceTitle,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 16.5,
              fontWeight: FontWeight.w800,
              color: textColor,
            ),
          ),
          SizedBox(height: 8),
          Text(
            profileDualSpaceSubtitle,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              color: subTextColor,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
