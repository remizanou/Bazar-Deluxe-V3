import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/widgets/Pages/pageReturnWidgets.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Page « Mon annonce » (page avec retour) ───────────────────────────────
/// Destination provisoire du bouton « Voir mon annonce » de l'écran de
/// confirmation. La fiche détaillée de l'annonce publiée reste à concevoir.
class AnnouncementPage extends StatelessWidget {
  const AnnouncementPage({super.key});

  static const String id = Routes.myAnnouncement;

  @override
  Widget build(BuildContext context) {
    return PageReturnWidget(
      title: myAnnouncementTitle,
      body: const Center(
        child: Text(
          myAnnouncementPlaceholder,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: "Manrope",
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF202833),
          ),
        ),
      ),
    );
  }
}
