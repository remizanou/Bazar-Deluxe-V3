import 'dart:io';

import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Functions/FormatAmount.dart';
import 'package:bazar_deluxe_v3/data/mocks/mockPublishData.dart';
import 'package:bazar_deluxe_v3/models/publishTypeModel.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/buttonWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Chips/publishCategoryChipWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Images/publishPhotoPickerWidget.dart';
import 'package:bazar_deluxe_v3/widgets/TextFields/textFieldWidget.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

// ─── Palette et mesures de la maquette Publier ─────────────────────────────
// Constantes locales pour respecter la fidélité visuelle de la maquette
// sans modifier la palette globale de l'application.
const Color _publishPrimary = Color(0xFF16849A);
const Color _publishPrimaryDark = Color(0xFF207F93);
const Color _publishProgressActive = Color(0xFF2798AF);
const Color _publishText = Color(0xFF202833);
const Color _publishSecondaryText = Color(0xFF74808A);
const Color _publishBorder = Color(0xFFE1E6EA);
const Color _publishIconTile = Color(0xFFEAF5F6);
const Color _publishBackground = Color(0xFFF5F7F9);
const Color _publishDisabled = Color(0xFFE4E9ED);
const Color _publishGradientStart = Color(0xFFD2EEE0);
const Color _publishGradientEnd = Color(0xFF99D6BC);

/// ─── Mixin de la page Publier ──────────────────────────────────────────────
/// Annonce en 3 étapes sur UNE SEULE page : 1. Type → 2. Détails → 3. Aperçu.
mixin PublishPageMixin<T extends StatefulWidget> on State<T> {
  // ─── Variables ────────────────────────────────────────────────────────────

  /// Étape courante : 0 = Type, 1 = Détails, 2 = Aperçu
  int step = 0;

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  final List<XFile> photos = [];

  PublishTypeModel? selectedType;
  String? selectedCategory;

  // ─── Functions ────────────────────────────────────────────────────────────

  void disposeControllers() {
    titleController.dispose();
    descriptionController.dispose();
    priceController.dispose();
  }

  /// Formulaire de l'étape « Détails » complet ?
  bool get isDetailsValid {
    final PublishTypeModel? type = selectedType;
    if (type == null) return false;
    if (type.hasPhotos && photos.isEmpty) return false;
    return titleController.text.trim().isNotEmpty &&
        selectedCategory != null &&
        priceController.text.trim().isNotEmpty &&
        descriptionController.text.trim().length >= 10;
  }

  /// Titre de l'AppBar selon l'étape courante.
  String get headerTitle {
    if (step == 2) return publishPreviewTitle;
    if (step >= 1 && selectedType != null) return selectedType!.headerTitle;
    return publishTitle;
  }

  /// Retour : Aperçu → Détails → Type → sortie de la page Publier.
  void onBack() {
    if (step > 0) {
      setState(() => step -= 1);
      return;
    }
    Navigator.pop(context);
  }

  void onNext() {
    if (!isDetailsValid) return;
    setState(() => step = 2);
  }

  /// Retour depuis l'aperçu vers le formulaire « Détails ».
  void onEditPreview() => setState(() => step = 1);

  void onChangeType() => setState(() => step = 0);

  /// Sélection d'un type d'annonce : avance directement à l'étape Détails.
  void onTypeSelected(PublishTypeModel type) {
    setState(() {
      if (selectedType?.id != type.id) {
        selectedType = type;
        selectedCategory = null;
      }
      step = 1;
    });
  }

  Future<void> onAddPhotos() async {
    final int remaining = MockPublishData.maxPhotos - photos.length;
    if (remaining <= 0) return;

    try {
      final List<XFile> result = await _picker.pickMultiImage(
        limit: remaining,
        imageQuality: 90,
      );
      if (!mounted) return;
      setState(() => photos.addAll(result.take(remaining)));
    } catch (_) {
      if (!mounted) return;
      _showSnackBar(comingSoon);
    }
  }

  void onRemovePhoto(int index) {
    setState(() => photos.removeAt(index));
  }

  void onMovePhoto(int index, int direction) {
    final int newIndex = index + direction;
    if (newIndex < 0 || newIndex >= photos.length) return;
    setState(() {
      final XFile photo = photos.removeAt(index);
      photos.insert(newIndex, photo);
    });
  }

  // ─── Données affichées dans l'aperçu ──────────────────────────────────────

  String get adTitle => titleController.text.trim();

  String get adCategory => selectedCategory ?? "";

  String get adDescription => descriptionController.text.trim();

  String get formattedPrice {
    final String raw = priceController.text.trim();
    final int? value = int.tryParse(raw.replaceAll(RegExp(r"[\s ]"), ""));
    return value == null ? raw : FormatFCFA(value);
  }

  // ─── Confirmation de publication ──────────────────────────────────────────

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
                  color: _publishSecondaryText,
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
                backgroundColor: _publishPrimaryDark,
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

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  // ─── Widgets ──────────────────────────────────────────────────────────────

  Widget buildBody(BuildContext context) {
    return Container(
      color: _publishBackground,
      child: Column(
        children: [
          buildStepper(context),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              child: KeyedSubtree(
                key: ValueKey<int>(step),
                child: buildStepContent(context),
              ),
            ),
          ),
          if (step == 1) buildActions(context),
          if (step == 2) buildPreviewFooter(context),
        ],
      ),
    );
  }

  /// Barre de progression « 1 · Type — 2 · Détails — 3 · Aperçu »
  Widget buildStepper(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(27, 19, 27, 16),
      child: Column(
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
                    height: 6,
                    decoration: BoxDecoration(
                      color: index <= step
                          ? _publishProgressActive
                          : _publishBorder,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 13),
          Row(
            children: [
              for (int index = 0; index < MockPublishData.steps.length; index++)
                Expanded(
                  child: Text(
                    MockPublishData.steps[index],
                    maxLines: 1,
                    style: TextStyle(
                      fontFamily: "Manrope",
                      fontSize: 12,
                      fontWeight: index == step
                          ? FontWeight.w700
                          : FontWeight.w500,
                      color: index == step
                          ? _publishPrimary
                          : _publishSecondaryText,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  /// Contenu de l'étape courante
  Widget buildStepContent(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 27),
      child: switch (step) {
        0 => buildStepType(context),
        1 => buildStepDetails(context),
        _ => buildStepPreview(context),
      },
    );
  }

  /// Étape 1 : choix du type d'annonce
  Widget buildStepType(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.only(top: 16, bottom: 20),
      children: [
        const Text(
          publishTypeTitle,
          style: TextStyle(
            fontFamily: "Manrope",
            fontSize: 19,
            height: 1.25,
            fontWeight: FontWeight.w800,
            color: _publishText,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          publishTypeSubtitle,
          style: TextStyle(
            fontFamily: "Manrope",
            fontSize: 14,
            height: 1.45,
            color: _publishSecondaryText,
          ),
        ),
        const SizedBox(height: 29),
        ...MockPublishData.types.map(
          (type) => _PublishTypeCard(
            type: type,
            selected: selectedType?.id == type.id,
            onTap: () => onTypeSelected(type),
          ),
        ),
      ],
    );
  }

  /// Étape 2 : formulaire propre au type sélectionné
  Widget buildStepDetails(BuildContext context) {
    final PublishTypeModel type = selectedType!;

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.only(top: 16, bottom: 20),
      children: [
        buildTypeBadge(type),
        if (type.hasPhotos) ...[
          const SizedBox(height: 18),
          PublishPhotoPickerWidget(
            photos: photos,
            maxPhotos: MockPublishData.maxPhotos,
            onAdd: onAddPhotos,
            onRemove: onRemovePhoto,
            onMove: onMovePhoto,
          ),
        ],
        const SizedBox(height: 18),
        _fieldLabel(type.titleLabel),
        TextFieldWidget(
          controller: titleController,
          hintText: type.titleHint,
          key: const ValueKey("publishTitleField"),
          borderRadius: 14,
          fontSize: 14,
          hintSize: 15,
          contentPadding: 16,
          verticalMargin: 0,
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 16),
        _fieldLabel(publishCategoryLabel),
        const SizedBox(height: 8),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: type.categories
              .map(
                (category) => PublishCategoryChipWidget(
                  label: category,
                  selected: selectedCategory == category,
                  onTap: () => setState(() => selectedCategory = category),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 16),
        _fieldLabel(type.priceLabel),
        TextFieldWidget(
          controller: priceController,
          hintText: type.priceHint,
          key: const ValueKey("publishPriceField"),
          keyboardType: TextInputType.number,
          borderRadius: 14,
          fontSize: 14,
          hintSize: 14,
          contentPadding: 16,
          verticalMargin: 0,
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 16),
        _fieldLabel(type.descriptionLabel),
        TextFieldWidget(
          controller: descriptionController,
          hintText: type.descriptionHint,
          key: const ValueKey("publishDescriptionField"),
          minLine: 4,
          maxLine: 4,
          textHeight: 1.5,
          borderRadius: 14,
          fontSize: 14,
          hintSize: 14,
          contentPadding: 16,
          verticalMargin: 0,
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }

  /// Badge du type sélectionné + retour à l'étape Type.
  Widget buildTypeBadge(PublishTypeModel type) {
    return Wrap(
      spacing: 10,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: _publishIconTile,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(type.icon, size: 16, color: _publishPrimaryDark),
              const SizedBox(width: 6),
              Text(
                type.title,
                style: const TextStyle(
                  fontFamily: "Manrope",
                  color: _publishPrimaryDark,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onChangeType,
            borderRadius: BorderRadius.circular(12),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6),
              child: Text(
                publishChangeType,
                style: TextStyle(
                  fontFamily: "Manrope",
                  color: _publishPrimaryDark,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _fieldLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: "Manrope",
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: _publishSecondaryText,
        ),
      ),
    );
  }

  // ─── Étape 3 : Aperçu ─────────────────────────────────────────────────────

  /// Étape 3 : l'annonce telle que l'acheteur la verra.
  Widget buildStepPreview(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.only(top: 16, bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            publishPreviewInfo,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 14,
              height: 1.45,
              color: _publishSecondaryText,
            ),
          ),
          const SizedBox(height: 20),
          buildAnnouncementCard(),
          const SizedBox(height: 18),
          buildSummaryCard(),
        ],
      ),
    );
  }

  /// Carte de l'annonce telle que les acheteurs la verront.
  Widget buildAnnouncementCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _publishBorder, width: 1.4),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildHero(),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  adTitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: _publishText,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  adCategory,
                  style: const TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 13,
                    color: _publishSecondaryText,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "$formattedPrice FCFA",
                  style: const TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: _publishPrimaryDark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Photo principale (produit physique) ou visuel illustratif par type.
  Widget buildHero() {
    final PublishTypeModel type = selectedType!;
    if (type.hasPhotos && photos.isNotEmpty) {
      return Image.file(
        File(photos.first.path),
        width: double.infinity,
        height: 200,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => buildPlaceholder(),
      );
    }
    return buildPlaceholder();
  }

  Widget buildPlaceholder() {
    return Container(
      width: double.infinity,
      height: 200,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_publishGradientStart, _publishGradientEnd],
        ),
      ),
      child: Center(
        child: Icon(
          selectedType!.previewIcon,
          size: 64,
          color: _publishPrimaryDark,
        ),
      ),
    );
  }

  /// Carte « Résumé » : photos, type d'annonce et description.
  Widget buildSummaryCard() {
    final PublishTypeModel type = selectedType!;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _publishBorder, width: 1.4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            publishSummaryTitle,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: _publishText,
            ),
          ),
          const SizedBox(height: 16),
          if (type.hasPhotos) ...[
            _summaryRow(publishPhotosLabel, "${photos.length}"),
            const SizedBox(height: 10),
            if (photos.isNotEmpty)
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: photos.map(_summaryPhoto).toList(),
              ),
            const SizedBox(height: 16),
          ],
          _summaryRow(publishSummaryType, type.title),
          const SizedBox(height: 16),
          const Text(
            publishSummaryDescription,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 14,
              color: _publishSecondaryText,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            adDescription,
            style: const TextStyle(
              fontFamily: "Manrope",
              fontSize: 14,
              height: 1.4,
              color: _publishSecondaryText,
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: "Manrope",
            fontSize: 14,
            color: _publishSecondaryText,
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontFamily: "Manrope",
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: _publishText,
            ),
          ),
        ),
      ],
    );
  }

  Widget _summaryPhoto(XFile photo) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.file(
        File(photo.path),
        width: 46,
        height: 46,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          width: 46,
          height: 46,
          color: _publishIconTile,
          child: const Icon(
            Icons.image_not_supported_rounded,
            size: 20,
            color: _publishPrimary,
          ),
        ),
      ),
    );
  }

  /// Pied de page « Modifier » + « Publier l'annonce » de l'étape Aperçu.
  Widget buildPreviewFooter(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(15, 10, 15, 11),
      decoration: BoxDecoration(
        color: whiteColor,
        border: Border(top: BorderSide(color: _publishBorder, width: 0.7)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 8,
            child: ButtonWidget(
              name: publishEdit,
              height: 48,
              radiusValue: 14,
              fontSize: 15,
              backgroundColor: _publishIconTile,
              foregroundColor: _publishPrimaryDark,
              onPressed: onEditPreview,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 12,
            child: ButtonWidget(
              name: publishSubmit,
              height: 48,
              radiusValue: 14,
              fontSize: 15,
              backgroundColor: _publishPrimaryDark,
              foregroundColor: Colors.white,
              onPressed: () => showPublishDialog(context),
            ),
          ),
        ],
      ),
    );
  }

  /// Pied de page « Continuer vers l'aperçu » de l'étape Détails.
  Widget buildActions(BuildContext context) {
    final bool valid = isDetailsValid;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(15, 10, 15, 11),
      decoration: BoxDecoration(
        color: whiteColor,
        border: Border(top: BorderSide(color: _publishBorder, width: 0.7)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            valid ? publishAllFieldsFilled : selectedType!.missingHint,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: "Manrope",
              color: _publishSecondaryText,
              fontSize: 12,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 8),
          ButtonWidget(
            name: publishContinuePreview,
            height: 48,
            radiusValue: 14,
            fontSize: 15,
            disabledBackgroundColor: _publishDisabled,
            disabledForegroundColor: _publishSecondaryText,
            onPressed: valid ? onNext : null,
          ),
        ],
      ),
    );
  }
}

/// Carte de choix du type d'annonce (maquette Publier).
class _PublishTypeCard extends StatelessWidget {
  final PublishTypeModel type;
  final bool selected;
  final VoidCallback onTap;

  const _PublishTypeCard({
    required this.type,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(27),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: selected ? _publishPrimary : _publishBorder,
                width: selected ? 2 : 1.4,
              ),
            ),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: selected ? _publishPrimary : _publishIconTile,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    type.icon,
                    size: 28,
                    color: selected ? Colors.white : _publishPrimary,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        type.title,
                        style: const TextStyle(
                          fontFamily: "Manrope",
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: _publishText,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        type.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: "Manrope",
                          fontSize: 13,
                          color: _publishSecondaryText,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  selected
                      ? Icons.check_circle_rounded
                      : Icons.chevron_right_rounded,
                  size: 22,
                  color: selected ? _publishPrimary : _publishSecondaryText,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
