import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Functions/FormatAmount.dart';
import 'package:bazar_deluxe_v3/data/mocks/mockPublishData.dart';
import 'package:bazar_deluxe_v3/models/objectModel.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/buttonWidget.dart';
import 'package:bazar_deluxe_v3/widgets/DropDowns/DropDownWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Sections/sectionHeaderWidget.dart';
import 'package:bazar_deluxe_v3/widgets/TextFields/textFieldWidget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Mixin de la page Publier ──────────────────────────────────────────────
/// Annonce en 3 étapes : 1. Infos → 2. Prix → 3. Publication.
mixin PublishPageMixin<T extends StatefulWidget> on State<T> {
  // ─── Variables ────────────────────────────────────────────────────────────

  /// Étape courante (0, 1, 2)
  int step = 0;

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  ObjectModel? category;
  ObjectModel? condition;
  ObjectModel? deliveryOption;

  String? titleError;
  String? priceError;

  // ─── Functions ────────────────────────────────────────────────────────────

  void disposeControllers() {
    titleController.dispose();
    descriptionController.dispose();
    priceController.dispose();
  }

  /// Validation de l'étape courante (erreurs affichées sous le champ)
  bool validateCurrentStep() {
    if (step == 0) {
      final bool valid = titleController.text.trim().isNotEmpty;
      setState(() => titleError = valid ? null : publishValidationRequired);
      return valid;
    }
    if (step == 1) {
      final String raw = priceController.text.replaceAll(RegExp(r"[\s ]"), "");
      final bool valid = raw.isNotEmpty && int.tryParse(raw) != null;
      setState(() => priceError = valid ? null : publishValidationRequired);
      return valid;
    }
    return true;
  }

  void onNext() {
    if (!validateCurrentStep()) return;
    if (step < MockPublishData.steps.length - 1) {
      setState(() => step++);
      return;
    }
    submit();
  }

  void onPrevious() {
    if (step == 0) return;
    setState(() => step--);
  }

  /// Publication (données fictives)
  void submit() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text(publishSuccess)));
    Navigator.pop(context);
  }

  void onPickPhoto() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text(comingSoon)));
  }

  // ─── Widgets ──────────────────────────────────────────────────────────────

  Widget buildBody(BuildContext context) {
    return Column(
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
        buildActions(context),
      ],
    );
  }

  /// Barre d'étapes « 1. Infos — 2. Prix — 3. Publication »
  Widget buildStepper(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 16),
      child: Row(
        children: List.generate(MockPublishData.steps.length, (index) {
          final bool done = index < step;
          final bool active = index == step;
          final Color lineColor = index <= step ? secondaryColor : borderColor;

          return Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    if (index > 0)
                      Expanded(child: Container(height: 2, color: lineColor)),
                    Container(
                      width: 26,
                      height: 26,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: done
                            ? secondaryColor
                            : active
                                ? primaryColor
                                : borderColor,
                      ),
                      child: Center(
                        child: done
                            ? const Icon(Icons.check_rounded, size: 16, color: whiteColor)
                            : Text(
                                "${index + 1}",
                                style: TextStyle(
                                  fontFamily: "Manrope",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                  color: active ? whiteColor : hintColor,
                                ),
                              ),
                      ),
                    ),
                    if (index < MockPublishData.steps.length - 1)
                      Expanded(child: Container(height: 2, color: lineColor)),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  MockPublishData.steps[index],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 11,
                    fontWeight: done || active ? FontWeight.w700 : FontWeight.w500,
                    color: done || active ? textColor : hintColor,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  /// Contenu de l'étape courante
  Widget buildStepContent(BuildContext context) {
    switch (step) {
      case 0:
        return buildStepInfos(context);
      case 1:
        return buildStepPrice(context);
      default:
        return buildStepReview(context);
    }
  }

  /// Étape 1 : photos, titre, catégorie, description
  Widget buildStepInfos(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 16),
      children: [
        const SectionHeaderWidget(title: publishPhotos),
        Text(
          publishPhotosHint,
          style: const TextStyle(
            fontFamily: "Manrope",
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: hintColor,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: List.generate(MockPublishData.maxPhotos, (index) {
            return InkWell(
              onTap: onPickPhoto,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: index == 0 ? primaryLightColor : whiteColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: index == 0 ? primaryColor : borderColor,
                    width: 1.4,
                  ),
                ),
                child: Icon(
                  index == 0 ? Icons.photo_camera_rounded : Icons.add_rounded,
                  size: 24,
                  color: index == 0 ? primaryColor : hintColor,
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 20),
        TextFieldWidget(
          controller: titleController,
          label: publishNameLabel,
          hintText: publishNameHint,
          errorText: titleError,
          prefix: const Icon(Icons.title_rounded, color: hintColor, size: 20),
        ),
        const SizedBox(height: 10),
        const Text(
          publishCategoryLabel,
          style: TextStyle(
            fontFamily: "Manrope",
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: textColor,
          ),
        ),
        DropDownWidget(
          elements: MockPublishData.categories,
          elementSelected: category,
          hint: publishCategoryHint,
          update: (value) => setState(() => category = value as ObjectModel?),
        ),
        const SizedBox(height: 10),
        TextFieldWidget(
          controller: descriptionController,
          label: publishDescriptionLabel,
          hintText: publishDescriptionHint,
          minLine: 4,
          maxLine: 6,
          textHeight: 1.5,
          prefix: null,
        ),
      ],
    );
  }

  /// Étape 2 : prix, état, livraison
  Widget buildStepPrice(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 16),
      children: [
        TextFieldWidget(
          controller: priceController,
          label: publishPriceLabel,
          hintText: publishPriceHint,
          errorText: priceError,
          keyboardType: TextInputType.number,
          prefix: const Icon(Icons.payments_rounded, color: hintColor, size: 20),
          inputSuffix: const Padding(
            padding: EdgeInsets.only(right: 14),
            child: Text(
              "FCFA",
              style: TextStyle(
                fontFamily: "Manrope",
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: primaryColor,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          "État du produit",
          style: TextStyle(
            fontFamily: "Manrope",
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: textColor,
          ),
        ),
        const SizedBox(height: 10),
        _ChoiceRow(
          elements: MockPublishData.conditions,
          selected: condition,
          onSelect: (value) => setState(() => condition = value),
        ),
        const SizedBox(height: 20),
        const Text(
          "Remise en main / livraison",
          style: TextStyle(
            fontFamily: "Manrope",
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: textColor,
          ),
        ),
        const SizedBox(height: 10),
        _ChoiceRow(
          elements: MockPublishData.deliveryOptions,
          selected: deliveryOption,
          onSelect: (value) => setState(() => deliveryOption = value),
        ),
      ],
    );
  }

  /// Étape 3 : récapitulatif
  Widget buildStepReview(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor, width: 1),
          ),
          child: Column(
            children: [
              _RecapRow(label: publishNameLabel, value: titleController.text),
              _RecapRow(label: publishCategoryLabel, value: category?.name ?? "—"),
              _RecapRow(
                label: publishPriceLabel,
                value: priceController.text.isEmpty
                    ? "—"
                    : "${FormatFCFA(int.tryParse(priceController.text) ?? 0)} FCFA",
              ),
              _RecapRow(label: "État", value: condition?.name ?? "—"),
              _RecapRow(label: "Livraison", value: deliveryOption?.name ?? "—", isLast: true),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: primaryLightColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.info_rounded, size: 20, color: primaryColor),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  "Votre annonce sera visible par tous les utilisateurs de Bazar Deluxe. Vous pourrez la modifier à tout moment depuis « Mes annonces ».",
                  style: TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 12.5,
                    height: 1.5,
                    fontWeight: FontWeight.w500,
                    color: subTextColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Barre d'actions : Précédent / Suivant / Publier
  Widget buildActions(BuildContext context) {
    final bool lastStep = step == MockPublishData.steps.length - 1;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: const BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [BoxShadow(color: shadowColor, blurRadius: 20, offset: Offset(0, -6))],
      ),
      child: Row(
        children: [
          if (step > 0) ...[
            SizedBox(
              width: 110,
              child: ButtonWidget(
                name: publishBack,
                variant: ButtonVariant.ghost,
                onPressed: onPrevious,
              ),
            ),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: ButtonWidget(
              name: lastStep ? publishSubmit : publishNext,
              icon: lastStep ? Icons.check_rounded : Icons.arrow_forward_rounded,
              onPressed: onNext,
            ),
          ),
        ],
      ),
    );
  }

  // ─── Helpers ──────────────────────────────────────────────────────────────
}

/// Ligne de récapitulatif (libellé → valeur).
class _RecapRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isLast;

  const _RecapRow({required this.label, required this.value, this.isLast = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        border: isLast ? null : Border(bottom: BorderSide(color: dividerColor, width: 1)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(
                fontFamily: "Manrope",
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: hintColor,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value.isEmpty ? "—" : value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontFamily: "Manrope",
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Rangée de choix (état, livraison).
class _ChoiceRow extends StatelessWidget {
  final List<ObjectModel> elements;
  final ObjectModel? selected;
  final Function(ObjectModel) onSelect;

  const _ChoiceRow({required this.elements, required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: elements.map((element) {
        final bool isSelected = selected?.id == element.id;
        return Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => onSelect(element),
            borderRadius: BorderRadius.circular(30),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
              decoration: BoxDecoration(
                color: isSelected ? primaryColor : whiteColor,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: isSelected ? primaryColor : borderColor,
                  width: 1.2,
                ),
              ),
              child: Text(
                element.name,
                style: TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                  color: isSelected ? whiteColor : subTextColor,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
