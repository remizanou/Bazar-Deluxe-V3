import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/pages/SearchPage/SearchPageMixin.dart';
import 'package:bazar_deluxe_v3/widgets/Pages/pageWidget.dart';
import 'package:flutter/widgets.dart';

/// ─── Page Recherche (onglet 1 du BottomNavBar) ─────────────────────────────
/// Résultats en direct sur le titre, la catégorie et le vendeur.
class SearchPage extends StatefulWidget {
  const SearchPage({super.key});
  

  static const String id = Routes.search;

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> with SearchPageMixin<SearchPage> {
  @override
  void dispose() {
    disposeSearchController();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      bottomNavBarIndex: 1,
      body: buildBody(context),
    );
  }
}
