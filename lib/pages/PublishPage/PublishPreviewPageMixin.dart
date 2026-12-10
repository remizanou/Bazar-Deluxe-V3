import 'dart:io';

import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Functions/FormatAmount.dart';
import 'package:bazar_deluxe_v3/data/mocks/mockPublishData.dart';
import 'package:bazar_deluxe_v3/models/publishTypeModel.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/buttonWidget.dart';
import 'package:material_ui/material_ui.dart';

// ─── Palette et mesures de la maquette Prévisualisation ────────────────────
const Color _previewPrimary = Color(0xFF2999AD);
const Color _previewDark = Color(0xFF207F93);
const Color _previewBackground = Color(0xFFF5F7F9);
const Color _previewGrey = Color(0xFF77838E);
const Color _previewBorder = Color(0xFFE1E6EA);
const Color _previewText = Color(0xFF202A33);
const Color _previewTile = Color(0xFFEAF5F7);
const Color _previewGradientStart = Color(0xFFD2EEE0);
const Color _previewGradientEnd = Color(0xFF99D6BC);

/// ─── Mixin de la page Prévisualisation ─────────────────────────────────────
/// Lit les données transmises par la page Publier via les arguments de route.
mixin PublishPreviewPageMixin<T extends StatefulWidget> on State<T> {
  Map<String, dynamic> get _args {
    final arguments = ModalRoute.of(context)?.settings.arguments;
    if (arguments is Map) return arguments.cast<String, dynamic>();
    return const {};
  }

  PublishTypeModel get publishType =>
      MockPublishData.typeById(_args["typeId"]?.toString());

  String get adTitle => (_args["title"] ?? "").toString();

  String get adCategory => (_args["category"] ?? "").toString();

  String get adDescription => (_args["description"] ?? "").toString();

  List<String> get photoPaths =>
      (_args["photos"] as List?)?.map((path) => path.toString()).toList() ??
      const [];

  String get formattedPrice {
    final String raw = (_args["price"] ?? "").toString();
    final int? value = int.tryParse(raw.replaceAll(RegExp(r"[\s ]"), ""));
    return value == null ? raw : FormatFCFA(value);
  }

  /// Confirmation de publication → écran « Annonce publiée ».
  void showPublishDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          title: const Text(
            publishConfirmTitle,
            style: TextStyle(
              fontFamily: "Manrope",
              fontWeight: FontWeight.bold,
            ),
          ),
          content: const Text(
            publishConfirmMessage,
            style: TextStyle(fontFamily: "Manrope"),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(
                cancel,
                style: TextStyle(
                  fontFamily: "Manrope",
                  fontWeight: FontWeight.w600,
                  color: _previewGrey,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                onPublishConfirmed(context);
              },
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: _previewDark,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                confirm,
                style: TextStyle(
                  fontFamily: "Manrope",
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  /// Quitte le parcours Publier et ouvre l'écran de confirmation.
  void onPublishConfirmed(BuildContext context) {
    Navigator.of(context).pushNamedAndRemoveUntil(
      Routes.publishSuccess,
      (Route<dynamic> route) => route.isFirst,
    );
  }

  // ─── Widgets ──────────────────────────────────────────────────────────────

  Widget buildPage(BuildContext context) {
    return Scaffold(
      backgroundColor: _previewBackground,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(26, 25, 26, 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildHeader(context),
                    const SizedBox(height: 18),
                    buildProgress(),
                    const SizedBox(height: 19),
                    const Text(
                      publishPreviewInfo,
                      style: TextStyle(
                        fontFamily: "Manrope",
                        fontSize: 19,
                        color: _previewGrey,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 20),
                    buildAnnouncementCard(),
                    const SizedBox(height: 25),
                    buildSummaryCard(),
                  ],
                ),
              ),
            ),
            buildFooter(context),
          ],
        ),
      ),
    );
  }

  /// En-tête : retour + titre « Prévisualisation ».
  Widget buildHeader(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 73,
          height: 73,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: _previewBorder),
          ),
          child: IconButton(
            onPressed: () => Navigator.maybePop(context),
            icon: const Icon(
              Icons.arrow_back_rounded,
              size: 27,
              color: _previewText,
            ),
          ),
        ),
        const SizedBox(width: 18),
        const Expanded(
          child: Text(
            publishPreviewTitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 29,
              fontWeight: FontWeight.bold,
              color: _previewText,
            ),
          ),
        ),
      ],
    );
  }

  /// Barre de progression : les trois étapes sont actives.
  Widget buildProgress() {
    return Column(
      children: [
        Row(
          children: [
            for (
              int index = 0;
              index < MockPublishData.steps.length;
              index++
            ) ...[
              if (index > 0) const SizedBox(width: 10),
              Expanded(
                child: Container(
                  height: 7,
                  decoration: BoxDecoration(
                    color: _previewPrimary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 15),
        Row(
          children: [
            for (int index = 0; index < MockPublishData.steps.length; index++)
              Expanded(
                child: Text(
                  MockPublishData.steps[index],
                  maxLines: 1,
                  style: TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 18,
                    fontWeight: index == 2 ? FontWeight.bold : FontWeight.w600,
                    color: index == 2 ? _previewDark : _previewGrey,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }

  /// Carte de l'annonce telle que les acheteurs la verront.
  Widget buildAnnouncementCard() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 450),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(34),
            border: Border.all(color: _previewBorder),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildHero(),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 17, 20, 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      adTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: "Manrope",
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: _previewText,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      adCategory,
                      style: const TextStyle(
                        fontFamily: "Manrope",
                        fontSize: 20,
                        color: _previewGrey,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "$formattedPrice FCFA",
                      style: const TextStyle(
                        fontFamily: "Manrope",
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: _previewDark,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Photo principale (produit physique) ou visuel illustratif par type.
  Widget buildHero() {
    if (publishType.hasPhotos && photoPaths.isNotEmpty) {
      return Image.file(
        File(photoPaths.first),
        width: double.infinity,
        height: 385,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => buildPlaceholder(),
      );
    }
    return buildPlaceholder();
  }

  Widget buildPlaceholder() {
    return Container(
      width: double.infinity,
      height: 385,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_previewGradientStart, _previewGradientEnd],
        ),
      ),
      child: Center(
        child: Icon(publishType.previewIcon, size: 104, color: _previewDark),
      ),
    );
  }

  /// Carte « Résumé » : type d'annonce et description.
  Widget buildSummaryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: _previewBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            publishSummaryTitle,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: _previewText,
            ),
          ),
          const SizedBox(height: 27),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                publishSummaryType,
                style: TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 23,
                  color: _previewGrey,
                ),
              ),
              Text(
                publishType.title,
                style: const TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: _previewText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            publishSummaryDescription,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 23,
              color: _previewGrey,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            adDescription,
            style: const TextStyle(
              fontFamily: "Manrope",
              fontSize: 20,
              color: _previewGrey,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  /// Pied de page fixe : Modifier + Publier l'annonce.
  Widget buildFooter(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(26, 20, 26, 22),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: _previewBorder, width: 0.8)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 8,
            child: ButtonWidget(
              name: publishEdit,
              height: 88,
              radiusValue: 28,
              fontSize: 23,
              backgroundColor: _previewTile,
              foregroundColor: _previewDark,
              onPressed: () => Navigator.pop(context),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 12,
            child: ButtonWidget(
              name: publishSubmit,
              height: 88,
              radiusValue: 28,
              fontSize: 21,
              backgroundColor: _previewDark,
              foregroundColor: Colors.white,
              onPressed: () => showPublishDialog(context),
            ),
          ),
        ],
      ),
    );
  }
}
