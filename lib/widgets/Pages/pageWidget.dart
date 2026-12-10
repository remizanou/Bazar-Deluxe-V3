import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/widgets/BottomNav/bottomNavBarWidget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Page globale SANS retour ──────────────────────────────────────────────
/// Utilisée par les pages du BottomNavBar : Accueil, Recherche, Panier, Compte.
/// Elle impose le fond de l'application et le BottomNavBar (onglet actif).
///
/// Exemple :
///   PageWidget(
///     bottomNavBarIndex: 0,
///     body: HomePageMixin.buildBody(context),
///   )
class PageWidget extends StatelessWidget {
  /// Index de l'onglet actif (0 Accueil, 1 Recherche, 2 Panier, 3 Compte)
  final int bottomNavBarIndex;

  /// Contenu de la page (déjà positionné sous la SafeArea haute)
  final Widget body;

  /// Bouton flottant optionnel
  final Widget? floatingButton;

  /// AppBar Material optionnelle (les pages utilisent plutôt un header custom)
  final PreferredSizeWidget? appBar;

  /// Étend la page derrière l'AppBar (header custom transparent)
  final bool extendBodyBehindAppBar;

  const PageWidget({
    super.key,
    required this.bottomNavBarIndex,
    required this.body,
    this.floatingButton,
    this.appBar,
    this.extendBodyBehindAppBar = false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: appBar,
      extendBodyBehindAppBar: extendBodyBehindAppBar,
      body: SafeArea(
        top: appBar == null,
        bottom: false,
        child: body,
      ),
      floatingActionButton: floatingButton,
      bottomNavigationBar: BottomNavBarWidget(currentIndex: bottomNavBarIndex),
    );
  }
}
