import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/pages/PublishPage/PublishPageMixin.dart';
import 'package:bazar_deluxe_v3/widgets/BottomNav/bottomNavBarWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Pages/pageReturnWidgets.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Page Publier (page avec retour) ───────────────────────────────────────
/// Annonce en 3 étapes sur une seule page : Type → Détails → Aperçu.
class PublishPage extends StatefulWidget {
  const PublishPage({super.key});

  static const String id = Routes.publish;

  @override
  State<PublishPage> createState() => _PublishPageState();
}

class _PublishPageState extends State<PublishPage>
    with PublishPageMixin<PublishPage> {
  static const Color _titleColor = Color(0xFF202833);

  @override
  void dispose() {
    disposeControllers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    /// Retour système (Android) : même comportement que le bouton du header.
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        onBack();
      },
      child: PageReturnWidget(
        titleWidget: Text(
          headerTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontFamily: "Manrope",
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: _titleColor,
            letterSpacing: -0.3,
          ),
        ),
        showBackLabel: false,
        paddingHorizontal: 0,
        backAction: onBack,
        trailing: step == 1 ? const _DraftBadge() : null,
        bottomNavigationBar: const BottomNavBarWidget(
          currentIndex: BottomNavBarWidget.noTab,
        ),
        body: buildBody(context),
      ),
    );
  }
}

/// Badge « Brouillon auto » affiché pendant l'étape Détails.
class _DraftBadge extends StatelessWidget {
  const _DraftBadge();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
        decoration: BoxDecoration(
          color: const Color(0xFFEAF5F7),
          borderRadius: BorderRadius.circular(22),
        ),
        child: const Text(
          publishDraftBadge,
          style: TextStyle(
            fontFamily: "Manrope",
            color: Color(0xFF207F93),
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
