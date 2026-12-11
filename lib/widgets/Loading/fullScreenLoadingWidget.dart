import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

// ─── Palette de l'écran d'envoi / de paiement ────────────────────────────────
const Color _loadingBackground = Color(0xFFF5F7F9);
const Color _loadingText = Color(0xFF202833);
const Color _loadingSecondary = Color(0xFF74808A);
const Color _loadingPrimary = Color(0xFF16849A);

/// ─── Écran de chargement plein écran ───────────────────────────────────────
/// Utilisé pendant l'envoi d'une demande et le traitement d'un paiement :
/// spinner + message parfaitement centrés, retour impossible (PopScope).
///
/// Exemple :
///   FullScreenLoadingWidget(title: paymentSending, hint: paymentSendingHint)
class FullScreenLoadingWidget extends StatelessWidget {
  final String title;
  final String hint;

  const FullScreenLoadingWidget({
    super.key,
    required this.title,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: _loadingBackground,
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(
                    width: 52,
                    height: 52,
                    child: CircularProgressIndicator(
                      strokeWidth: 4.5,
                      color: _loadingPrimary,
                      backgroundColor: Color(0xFFE4EEF2),
                      strokeCap: StrokeCap.round,
                    ),
                  ),
                  const SizedBox(height: 26),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: "Manrope",
                      fontSize: 16.5,
                      fontWeight: FontWeight.w700,
                      color: _loadingText,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    hint,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: "Manrope",
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                      color: _loadingSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
