import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Functions/goTo.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/buttonWidget.dart';
import 'package:material_ui/material_ui.dart';

// ─── Palette et mesures de la maquette Annonce publiée ─────────────────────
// Alignée sur la palette et l'échelle des étapes de publication (PublishPage)
// pour que la confirmation soit visuellement harmonisée avec le parcours.
const Color _successPrimary = Color(0xFF207F93);
const Color _successTile = Color(0xFFEAF5F6);
const Color _successGreen = Color(0xFF209D70);
const Color _successBackground = Color(0xFFF5F7F9);
const Color _successText = Color(0xFF202833);
const Color _successGrey = Color(0xFF74808A);

/// ─── Mixin de la page Annonce publiée ──────────────────────────────────────
/// Écran de confirmation affiché après la publication de l'annonce.
mixin PublishSuccessPageMixin<T extends StatefulWidget> on State<T> {
  Widget buildPage(BuildContext context) {
    return Scaffold(
      backgroundColor: _successBackground,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Column(
                    children: [
                      SizedBox(height: constraints.maxHeight * 0.09),
                      buildSuccessIcon(),
                      const SizedBox(height: 24),
                      const Text(
                        publishPublishedTitle,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: "Manrope",
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: _successText,
                          letterSpacing: -0.3,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 420),
                        child: const Text(
                          publishPublishedMessage,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: "Manrope",
                            fontSize: 15,
                            height: 1.5,
                            color: _successGrey,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      ButtonWidget(
                        name: publishViewAd,
                        height: 48,
                        radiusValue: 14,
                        fontSize: 15,
                        backgroundColor: _successPrimary,
                        foregroundColor: Colors.white,
                        onPressed: () =>
                            GotoReturn(context, Routes.myAnnouncement, null),
                      ),
                      const SizedBox(height: 14),
                      ButtonWidget(
                        name: publishBackHome,
                        height: 48,
                        radiusValue: 14,
                        fontSize: 15,
                        backgroundColor: _successTile,
                        foregroundColor: _successPrimary,
                        onPressed: () => Goto(context, Routes.home),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget buildSuccessIcon() {
    return Container(
      width: 96,
      height: 96,
      decoration: const BoxDecoration(
        color: _successGreen,
        shape: BoxShape.circle,
      ),
      child: const Center(
        child: Icon(Icons.check_rounded, size: 48, color: Colors.white),
      ),
    );
  }
}
