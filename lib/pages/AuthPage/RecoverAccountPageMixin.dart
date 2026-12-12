import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/pages/AuthPage/AuthFormMixin.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/buttonWidget.dart';
import 'package:flutter/widgets.dart';

/// ─── Mixin de l'écran « Récupérer mon compte » ─────────────────────────────
/// Choix du téléphone ou de l'e-mail associé au compte, puis envoi d'un code
/// de vérification (prototype : aucun envoi réel).
mixin RecoverAccountPageMixin<T extends StatefulWidget>
    on State<T>, AuthFormMixin<T> {
  // ─── Functions ────────────────────────────────────────────────────────────

  /// Envoi du code de vérification (prototype : aucun envoi réel)
  void onSendCode() => showAuthDemoMessage(authRecoverDemo);

  // ─── Widgets ──────────────────────────────────────────────────────────────

  Widget buildPage(BuildContext context) {
    return buildAuthPage(
      showBack: true,
      children: [
        const SizedBox(height: 10),
        buildAuthTitle(recoverTitle, recoverSubtitle),
        const SizedBox(height: 22),
        buildFormCard(child: buildForm(context)),
      ],
    );
  }

  /// Formulaire de récupération
  Widget buildForm(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildMethodSelector(),
        const SizedBox(height: 16),
        buildContactField(),
        const SizedBox(height: 20),
        ButtonWidget(
          name: recoverSubmit,
          height: 52,
          radiusValue: 14,
          fontSize: 14.5,
          onPressed: onSendCode,
        ),
        // const SizedBox(height: 12),
        // buildDemoNote(recoverDemoNote),
      ],
    );
  }
}
