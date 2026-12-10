import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Functions/goTo.dart';
import 'package:bazar_deluxe_v3/data/mocks/mockCategories.dart';
import 'package:bazar_deluxe_v3/data/mocks/mockProducts.dart';
import 'package:bazar_deluxe_v3/data/mocks/mockSearchData.dart';
import 'package:bazar_deluxe_v3/models/categoryModel.dart';
import 'package:bazar_deluxe_v3/models/productModel.dart';
import 'package:bazar_deluxe_v3/widgets/Cards/productCardWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Chips/categoryChipWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Empty/emptyStateWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Sections/sectionHeaderWidget.dart';
import 'package:bazar_deluxe_v3/widgets/TextFields/textFieldWidget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Mixin de la page Recherche ────────────────────────────────────────────
mixin SearchPageMixin<T extends StatefulWidget> on State<T> {
  // ─── Variables ────────────────────────────────────────────────────────────

  final TextEditingController searchController = TextEditingController();

  /// Texte saisi dans le champ de recherche
  String query = "";

  /// Catégorie sélectionnée
  String selectedCategory = MockCategories.all.name;

  // ─── Functions ────────────────────────────────────────────────────────────

  void onQueryChanged(String value) => setState(() => query = value);

  /// Applique une recherche suggérée (chips « recherches récentes »)
  void applySearch(String value) {
    searchController.text = value;
    setState(() => query = value);
  }

  void clearSearch() {
    searchController.clear();
    setState(() => query = "");
  }

  void onCategorySelected(CategoryModel category) {
    setState(() => selectedCategory = category.name);
  }

  void disposeSearchController() => searchController.dispose();

  /// Résultats : titre / catégorie / vendeur + filtre de catégorie
  List<ProductModel> get results {
    var list = MockProducts.search(query);
    if (selectedCategory != MockCategories.all.name) {
      list = list
          .where((product) => product.category.toLowerCase() == selectedCategory.toLowerCase())
          .toList();
    }
    return list;
  }

  bool get showRecent => query.trim().isEmpty && selectedCategory == MockCategories.all.name;

  /// Ouvre la fiche produit (page avec retour)
  void goToDetail(ProductModel product) {
    GotoReturn(context, Routes.productDetail, {"productId": product.id});
  }

  // ─── Widgets ──────────────────────────────────────────────────────────────

  Widget buildBody(BuildContext context) {
    return Column(
      children: [
        buildSearchField(context),
        const SizedBox(height: 8),
        buildCategories(context),
        const SizedBox(height: 4),
        Expanded(
          child: showRecent ? buildRecentSearches(context) : buildResults(context),
        ),
      ],
    );
  }

  /// Champ de recherche avec préfixe et bouton d'effacement
  Widget buildSearchField(BuildContext context) {
    return TextFieldWidget(
      controller: searchController,
      hintText: searchHint,
      fillColor: whiteColor,
      contentPadding: 12,
      prefix: const Icon(Icons.search_rounded, color: primaryColor, size: 22),
      suffix: query.isEmpty
          ? const Icon(Icons.keyboard_voice_rounded, color: hintColor, size: 20)
          : InkWell(
              onTap: clearSearch,
              borderRadius: BorderRadius.circular(20),
              child: const Icon(Icons.cancel_rounded, color: hintColor, size: 20),
            ),
      suffixWidth: 44,
      onChanged: onQueryChanged,
    );
  }

  /// Chips de catégories
  Widget buildCategories(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: MockCategories.withAll.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = MockCategories.withAll[index];
          return CategoryChipWidget(
            category: category,
            selected: selectedCategory == category.name,
            onTap: () => onCategorySelected(category),
          );
        },
      ),
    );
  }

  /// Recherches récentes / tendances (aucune requête saisie)
  Widget buildRecentSearches(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        SectionHeaderWidget(title: searchRecentTitle),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: MockSearchData.recentSearches
              .map(
                (term) => _SuggestionChip(
                  label: term,
                  icon: Icons.history_rounded,
                  onTap: () => applySearch(term),
                ),
              )
              .toList(),
        ),
        const SectionHeaderWidget(title: "Tendances"),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: MockSearchData.trendingSearches
              .map(
                (term) => _SuggestionChip(
                  label: term,
                  icon: Icons.trending_up_rounded,
                  onTap: () => applySearch(term),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  /// Grille des résultats
  Widget buildResults(BuildContext context) {
    final list = results;

    if (list.isEmpty) {
      return const EmptyStateWidget(
        icon: Icons.search_off_rounded,
        title: searchEmptyTitle,
        subtitle: searchEmptySubtitle,
      );
    }

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Text(
            "${list.length} $searchResultCount",
            style: const TextStyle(
              fontFamily: "Manrope",
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: hintColor,
            ),
          ),
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.63,
          ),
          itemCount: list.length,
          itemBuilder: (context, index) {
            return ProductCardWidget(
              product: list[index],
              onTap: () => goToDetail(list[index]),
            );
          },
        ),
      ],
    );
  }

  // ─── Helpers ──────────────────────────────────────────────────────────────
}

/// Pastille de suggestion de recherche.
class _SuggestionChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final Function()? onTap;

  const _SuggestionChip({required this.label, required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(30),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: borderColor, width: 1.2),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 15, color: primaryColor),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: subTextColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
