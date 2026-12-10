import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/pages/HomePage/HomePageMixin.dart';
import 'package:bazar_deluxe_v3/widgets/Pages/pageWidget.dart';
import 'package:flutter/widgets.dart';

/// ─── Page Accueil (onglet 0 du BottomNavBar) ───────────────────────────────
/// Recherche, catégories, bannières « Vendez en 3 étapes », cartes produits.
/// La logique (variables / fonctions / widgets) vit dans HomePageMixin.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  static const String id = Routes.home;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with HomePageMixin<HomePage> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(
      bottomNavBarIndex: 0,
      body: buildBody(context),
    );
  }
}
