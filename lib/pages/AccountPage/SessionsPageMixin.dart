import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/data/mocks/mockAccountData.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/buttonWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Pages/pageReturnWidgets.dart';
import 'package:bazar_deluxe_v3/widgets/Sections/sectionHeaderWidget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Mixin de l'écran « Sessions de connexion » ────────────────────────────
/// Liste les appareils connectés au compte et propose la déconnexion de cet
/// appareil. Prototype : les sessions distantes ne sont pas synchronisées.
mixin SessionsPageMixin<T extends StatefulWidget> on State<T> {
  // ─── Functions ────────────────────────────────────────────────────────────

  /// Révocation d'une session distante (prototype : aucun appel réseau)
  void onRevoke(DeviceSession session) => showMessage(comingSoon);

  /// Déconnexion de l'appareil courant : ferme la session et revient à
  /// l'onglet Compte, qui repasse à l'état visiteur.
  void onLogoutDevice() {
    MockSession.logout();
    Navigator.pop(context);
  }

  /// Message de démonstration (prototype, sans serveur)
  void showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  // ─── Widgets ──────────────────────────────────────────────────────────────

  Widget buildPage(BuildContext context) {
    return PageReturnWidget(
      title: sessionsTitle,
      showBackLabel: false,
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          const SectionHeaderWidget(title: sessionsDevicesTitle),
          for (final session in MockAccountData.sessions) buildDeviceCard(session),
          const SizedBox(height: 14),
          const Text(
            sessionsNote,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: subTextColor,
              height: 1.5,
            ),
          ),
          const SectionHeaderWidget(title: sessionsSecurityTitle),
          ButtonWidget(
            name: sessionsLogoutDevice,
            variant: ButtonVariant.outline,
            height: 52,
            radiusValue: 14,
            fontSize: 14.5,
            onPressed: onLogoutDevice,
          ),
        ],
      ),
    );
  }

  /// Carte d'un appareil connecté
  Widget buildDeviceCard(DeviceSession session) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: primaryLightColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              session.canRevoke ? Icons.smartphone_rounded : Icons.desktop_windows_rounded,
              size: 20,
              color: primaryColor,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  session.title,
                  style: const TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  session.subtitle,
                  style: const TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: subTextColor,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          buildDeviceTrailing(session),
        ],
      ),
    );
  }

  /// Pastille d'état (+ « Révoquer » pour les appareils distants)
  Widget buildDeviceTrailing(DeviceSession session) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        buildBadge(session.badge, active: session.isActive),
        if (session.canRevoke) ...[
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => onRevoke(session),
            child: const Text(
              sessionsRevoke,
              style: TextStyle(
                fontFamily: "Manrope",
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: errorColor,
              ),
            ),
          ),
        ],
      ],
    );
  }

  /// Pastille d'état (« Active » vert, « Exemple » neutre)
  Widget buildBadge(String text, {required bool active}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: active ? successColor.withValues(alpha: 0.12) : dividerColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: "Manrope",
          fontSize: 11.5,
          fontWeight: FontWeight.w700,
          color: active ? successColor : subTextColor,
        ),
      ),
    );
  }
}
