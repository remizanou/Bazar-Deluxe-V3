import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Functions/goTo.dart';
import 'package:bazar_deluxe_v3/blocs/notificationBloc/notification_store.dart';
import 'package:bazar_deluxe_v3/data/mocks/mockCategories.dart';
import 'package:bazar_deluxe_v3/data/mocks/mockHomeData.dart';
import 'package:bazar_deluxe_v3/data/mocks/mockProducts.dart';
import 'package:bazar_deluxe_v3/models/categoryModel.dart';
import 'package:bazar_deluxe_v3/models/productModel.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/ContainerIconButtonWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/buttonWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Cards/productCardWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Chips/categoryChipWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Sections/sectionHeaderWidget.dart';
import 'package:bazar_deluxe_v3/widgets/TextFields/textFieldWidget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Mixin de la page Accueil ──────────────────────────────────────────────
/// Architecture de l'application : chaque page possède son mixin qui regroupe
/// Variables / Functions / Widgets / Helpers. Le State de la page l'utilise
/// via `with HomePageMixin<HomePage>`.
mixin HomePageMixin<T extends StatefulWidget> on State<T> {
  // ─── Variables ────────────────────────────────────────────────────────────

  /// Catégorie sélectionnée dans les chips
  String selectedCategory = MockCategories.all.name;

  // ─── Functions ────────────────────────────────────────────────────────────

  /// Filtre le catalogue selon la catégorie choisie
  List<ProductModel> get filteredProducts => MockProducts.byCategory(selectedCategory);

  void onCategorySelected(CategoryModel category) {
    setState(() => selectedCategory = category.name);
  }

  /// Ouvre la fiche produit (page avec retour)
  void goToDetail(ProductModel product) {
    GotoReturn(context, Routes.productDetail, {"productId": product.id});
  }

  /// Ouvre la recherche (onglet du BottomNavBar)
  void goToSearch() => Goto(context, Routes.search);

  /// Ouvre le panier (onglet du BottomNavBar)
  void goToCart() => Goto(context, Routes.cart);

  /// Ouvre les notifications (page avec retour)
  void goToNotifications() => GotoReturn(context, Routes.notifications, null);

  /// Ouvre la publication d'annonce (page avec retour)
  void goToPublish() => GotoReturn(context, Routes.publish, null);

  // ─── Widgets ──────────────────────────────────────────────────────────────

  /// Corps complet de la page
  /// Le header (logo, localisation, panier, notifications) reste fixe en haut ;
  /// seul le contenu sous le header défile.
  Widget buildBody(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
          child: buildHeader(context),
        ),
        Expanded(
          child: ListView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 32),
            children: [
              buildSearchBar(context),
              const SizedBox(height: 16),
              buildCategories(context),
              const SizedBox(height: 16),
              buildBanner(context),
              SectionHeaderWidget(
                title: sectionNew,
                actionLabel: sectionSeeAll,
                onAction: goToSearch,
              ),
              buildProductGrid(context),
            ],
          ),
        ),
      ],
    );
  }

  /// Logo + localisation + actions (panier, notifications)
  Widget buildHeader(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: publishGradient,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(13),
          ),
          child: const Center(
            child: Text(
              "B",
              style: TextStyle(
                fontFamily: "Manrope",
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: whiteColor,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                appName,
                style: TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: textColor,
                ),
              ),
              // Text(
              //   "Lomé, Togo",
              //   style: TextStyle(
              //     fontFamily: "Manrope",
              //     fontSize: 11.5,
              //     fontWeight: FontWeight.w500,
              //     color: hintColor,
              //   ),
              // ),
            ],
          ),
        ),
        ContainerIconButtonWidget(
          icon: Icons.shopping_bag_rounded,
          onTap: goToCart,
        ),
        const SizedBox(width: 8),
        ListenableBuilder(
          listenable: notificationStore,
          builder: (context, _) => ContainerIconButtonWidget(
            icon: Icons.notifications_none_rounded,
            onTap: goToNotifications,
            badge: notificationStore.unreadCount,
          ),
        ),
      ],
    );
  }

  /// Barre de recherche (redirige vers l'onglet Recherche)
  Widget buildSearchBar(BuildContext context) {
    return TextFieldWidget(
      readOnly: true,
      hintText: searchHint,
      fillColor: whiteColor,
      contentPadding: 12,
      prefix: const Icon(Icons.search_rounded, color: hintColor, size: 22),
      suffix: const Icon(Icons.tune_rounded, color: primaryColor, size: 20),
      suffixWidth: 44,
      onTap: goToSearch,
    );
  }

  /// Chips de catégories (filtre du catalogue)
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

  /// Bannière « Vendez en 3 étapes »
  Widget buildBanner(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: publishGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(color: Color(0x33147D98), blurRadius: 16, offset: Offset(0, 8)),
        ],
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  bannerTitle,
                  style: TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: whiteColor,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  bannerSubtitle,
                  style: TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                    color: Color(0xCCFFFFFF),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          ButtonWidget(
            name: bannerAction,
            backgroundColor: whiteColor,
            foregroundColor: primaryColor,
            width: 96,
            height: 40,
            fontSize: 14,
            onPressed: goToPublish,
          ),
        ],
      ),
    );
  }

  /// Grille de cartes produits (2 colonnes)
  Widget buildProductGrid(BuildContext context) {
    final products = filteredProducts;

    if (products.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 30),
        child: Center(
          child: Text(
            "Aucun produit dans cette catégorie",
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: hintColor,
            ),
          ),
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.only(top: 4),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: MockHomeData.gridColumns,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.63,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        return ProductCardWidget(
          product: products[index],
          onTap: () => goToDetail(products[index]),
        );
      },
    );
  }

  // ─── Helpers ──────────────────────────────────────────────────────────────
}
