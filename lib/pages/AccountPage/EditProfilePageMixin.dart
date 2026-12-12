import 'dart:io';

import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/data/mocks/mockAccountData.dart';
import 'package:bazar_deluxe_v3/data/mocks/mockPublishData.dart';
import 'package:bazar_deluxe_v3/models/objectModel.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/ContainerIconButtonWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/buttonWidget.dart';
import 'package:bazar_deluxe_v3/widgets/DropDowns/DropDownWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Notifications/notificationBarWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Pages/pageReturnWidgets.dart';
import 'package:bazar_deluxe_v3/widgets/TextFields/textFieldWidget.dart';
import 'package:flutter/widgets.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Mixin de l'écran « Modifier le profil » ───────────────────────────────
/// Formulaire d'édition du profil vendeur : photo, nom, identifiant public,
/// catégorie, site web, pays et téléphone. Prototype : aucune donnée n'est
/// réellement envoyée.
mixin EditProfilePageMixin<T extends StatefulWidget> on State<T> {
  // ─── Variables ────────────────────────────────────────────────────────────

  final ImagePicker _picker = ImagePicker();

  /// Photo de profil sélectionnée localement (null = avatar par défaut)
  XFile? photo;

  final TextEditingController nameController =
      TextEditingController(text: MockAccountData.user.name);
  final TextEditingController usernameController =
      TextEditingController(text: MockAccountData.user.username);
  final TextEditingController websiteController =
      TextEditingController(text: MockAccountData.user.website);
  final TextEditingController countryController =
      TextEditingController(text: "Bénin");
  final TextEditingController phoneController =
      TextEditingController(text: MockAccountData.user.phone);

  ObjectModel? selectedCategory = MockPublishData.categories.firstWhere(
    (category) => category.name == MockAccountData.user.category,
    orElse: () => MockPublishData.categories.first,
  );

  // ─── Functions ────────────────────────────────────────────────────────────

  void disposeEditProfileControllers() {
    nameController.dispose();
    usernameController.dispose();
    websiteController.dispose();
    countryController.dispose();
    phoneController.dispose();
  }

  /// Sélection d'une nouvelle photo depuis la galerie
  Future<void> pickPhoto() async {
    final XFile? picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;
    setState(() => photo = picked);
    showMessage(editProfilePhotoUpdated);
  }

  /// Retrait de la photo de profil
  void removePhoto() => setState(() => photo = null);

  /// Enregistrement du profil (prototype : aucun envoi réel)
  void onSave() {
    showMessage(profileUpdatedToast);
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
      title: editProfileTitle,
      showBackLabel: false,
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(top: 8, bottom: 32),
        children: [
          buildPhotoSection(context),
          const SizedBox(height: 18),
          buildField(editProfileNameLabel, nameController),
          const SizedBox(height: 16),
          buildField(
            editProfileUsernameLabel,
            usernameController,
            note: editProfileUsernameNote,
          ),
          const SizedBox(height: 10),
          buildCategoryField(context),
          const SizedBox(height: 14),
          buildField(
            editProfileWebsiteLabel,
            websiteController,
            keyboardType: TextInputType.url,
          ),
          const SizedBox(height: 16),
          buildField(editProfileCountryLabel, countryController),
          const SizedBox(height: 16),
          const NotificationBarWidget(message: editProfilePhotoUpdated),
          const SizedBox(height: 16),
          buildField(
            editProfilePhoneLabel,
            phoneController,
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 28),
          ButtonWidget(
            name: editProfileSave,
            height: 52,
            radiusValue: 14,
            fontSize: 15,
            onPressed: onSave,
          ),
        ],
      ),
    );
  }

  /// Avatar + liens « Modifier la photo » / « Retirer » + note
  Widget buildPhotoSection(BuildContext context) {
    return Column(
      children: [
        buildAvatar(context),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: pickPhoto,
              child: const Text(
                editProfilePhotoAction,
                style: TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: primaryColor,
                ),
              ),
            ),
            const SizedBox(width: 18),
            GestureDetector(
              onTap: removePhoto,
              child: const Text(
                editProfilePhotoRemove,
                style: TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: errorColor,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        const Text(
          editProfilePhotoNote,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: "Manrope",
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: subTextColor,
            height: 1.4,
          ),
        ),
      ],
    );
  }

  /// Avatar circulaire avec pastille appareil photo
  Widget buildAvatar(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 108,
          height: 108,
          clipBehavior: Clip.antiAlias,
          decoration: const BoxDecoration(
            color: primaryColor,
            shape: BoxShape.circle,
          ),
          child: photo != null
              ? Image.file(File(photo!.path), fit: BoxFit.cover)
              : const Icon(Icons.person_rounded, size: 56, color: whiteColor),
        ),
        Positioned(
          right: 0,
          bottom: 0,
          child: ContainerIconButtonWidget(
            icon: Icons.photo_camera_rounded,
            height: 34,
            width: 34,
            iconSize: 18,
            padding: 7,
            color: whiteColor,
            backgroundColor: primaryColor,
            borderColor: whiteColor,
            onTap: pickPhoto,
          ),
        ),
      ],
    );
  }

  /// Libellé de champ (style des formulaires de l'application)
  Widget buildFieldLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontFamily: "Manrope",
        fontSize: 13.5,
        fontWeight: FontWeight.w700,
        color: subTextColor,
      ),
    );
  }

  /// Champ de texte précédé de son libellé (et note optionnelle)
  Widget buildField(
    String label,
    TextEditingController controller, {
    String? note,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildFieldLabel(label),
        const SizedBox(height: 9),
        TextFieldWidget(
          controller: controller,
          keyboardType: keyboardType,
          borderRadius: 14,
          fontSize: 14.5,
          hintSize: 14.5,
          contentPadding: 16,
          verticalMargin: 0,
        ),
        if (note != null) ...[
          const SizedBox(height: 8),
          Text(
            note,
            style: const TextStyle(
              fontFamily: "Manrope",
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: subTextColor,
              height: 1.4,
            ),
          ),
        ],
      ],
    );
  }

  /// Sélecteur de catégorie (reprend les catégories de la publication)
  Widget buildCategoryField(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildFieldLabel(editProfileCategoryLabel),
        const SizedBox(height: 3),
        DropDownWidget(
          elements: MockPublishData.categories,
          elementSelected: selectedCategory,
          hint: editProfileCategoryLabel,
          update: (value) => setState(() => selectedCategory = value as ObjectModel),
        ),
      ],
    );
  }
}
