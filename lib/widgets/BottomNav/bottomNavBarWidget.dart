import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Functions/goTo.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── BottomNavBar de l'application ─────────────────────────────────────────
/// 4 onglets (Accueil, Recherche, Activité, Compte) + bouton central « Publier ».
/// L'onglet Activité liste les commandes et demandes de service.
/// Toutes les navigations passent par Goto (base/Functions/goTo.dart).
class BottomNavBarWidget extends StatelessWidget {
  final int currentIndex;

  const BottomNavBarWidget({super.key, required this.currentIndex});

  /// Aucun onglet actif (ex : page Publier, ouverte depuis le bouton central)
  static const int noTab = -1;

  static const List<_NavItem> _items = [
    _NavItem(icon: Icons.home_rounded, label: navHome, route: Routes.home),
    _NavItem(icon: Icons.search_rounded, label: navSearch, route: Routes.search),
    _NavItem(icon: Icons.receipt_long_rounded, label: navCart, route: Routes.orders),
    _NavItem(icon: Icons.person_rounded, label: navAccount, route: Routes.account),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(color: shadowColor, blurRadius: 20, offset: const Offset(0, -6)),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: [
              _buildItem(context, 0),
              _buildItem(context, 1),
              _buildPublishButton(context),
              _buildItem(context, 2),
              _buildItem(context, 3),
            ],
          ),
        ),
      ),
    );
  }

  /// Onglet classique (icône + libellé)
  Widget _buildItem(BuildContext context, int index) {
    final item = _items[index];
    final bool selected = currentIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () {
          if (!selected) Goto(context, item.route);
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
              decoration: BoxDecoration(
                color: selected ? primaryLightColor : Colors.transparent,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Icon(
                item.icon,
                size: 22,
                color: selected ? primaryColor : hintColor,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              item.label,
              style: TextStyle(
                fontFamily: "Manrope",
                fontSize: 11,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? primaryColor : hintColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Bouton central « Publier » (surélevé, dégradé turquoise → bleu pétrole)
  Widget _buildPublishButton(BuildContext context) {
    /// Sur la page Publier elle-même, le bouton ne relance pas la page.
    final bool onPublishPage =
        ModalRoute.of(context)?.settings.name == Routes.publish;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          if (onPublishPage) return;
          GotoReturn(context, Routes.publish, null);
        },
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 0,
              right: 0,
              top: 34,
              child: Text(
                navPublish,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: primaryColor,
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: -26,
              child: Center(
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: publishGradient,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(color: Color(0x66147D98), blurRadius: 14, offset: Offset(0, 6)),
                    ],
                  ),
                  child: const Icon(Icons.add_rounded, color: whiteColor, size: 32),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Description d'un onglet du BottomNavBar.
class _NavItem {
  final IconData icon;
  final String label;
  final String route;

  const _NavItem({required this.icon, required this.label, required this.route});
}
