import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/widgets/BottomNav/bottomNavBarWidget.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Icônes système lisibles ───────────────────────────────────────────────
/// Le fond de ces pages est clair (bgColor) : les icônes de la barre d'état
/// (heure, réseau, Wi-Fi, batterie) doivent donc être sombres pour rester
/// lisibles, y compris lorsque le téléphone est réglé en mode sombre.
/// C'est le même comportement que l'AppBar des pages avec retour.
const SystemUiOverlayStyle _pageOverlayStyle = SystemUiOverlayStyle(
  statusBarColor: Colors.transparent,
  statusBarIconBrightness: Brightness.dark,
  statusBarBrightness: Brightness.light,
  systemNavigationBarColor: Colors.transparent,
  systemNavigationBarDividerColor: Colors.transparent,
  systemNavigationBarIconBrightness: Brightness.dark,
  systemNavigationBarContrastEnforced: false,
);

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
    /// ─── Mode Edge-to-Edge ─────────────────────────────────────────────────
    /// Le SafeArea est placé DANS le Scaffold : le fond de la page (et donc le
    /// header) s'étend jusqu'en haut de l'écran, derrière la barre d'état
    /// (heure, réseau, Wi-Fi, batterie), comme sur WhatsApp.
    /// Le contenu reste sous les icônes système grâce au SafeArea interne.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: _pageOverlayStyle,
      child: Scaffold(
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
      ),
    );
  }
}
