import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Functions/goTo.dart';
import 'package:bazar_deluxe_v3/blocs/cartBloc/cart_store.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── BottomNavBar de l'application ─────────────────────────────────────────
/// 4 onglets (Accueil, Recherche, Panier, Compte) + bouton central « Publier ».
/// Toutes les navigations passent par Goto (base/Functions/goTo.dart).
class BottomNavBarWidget extends StatelessWidget {
  final int currentIndex;

  const BottomNavBarWidget({super.key, required this.currentIndex});

  static const List<_NavItem> _items = [
    _NavItem(icon: Icons.home_rounded, label: navHome, route: Routes.home),
    _NavItem(icon: Icons.search_rounded, label: navSearch, route: Routes.search),
    _NavItem(icon: Icons.shopping_bag_rounded, label: navCart, route: Routes.cart),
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
              child: item.route == Routes.cart
                  ? _buildCartIcon(selected)
                  : Icon(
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

  /// Icône panier avec badge du nombre d'articles
  Widget _buildCartIcon(bool selected) {
    return ListenableBuilder(
      listenable: cartStore,
      builder: (context, _) {
        final int count = cartStore.count;
        return SizedBox(
          width: 34,
          height: 26,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              Icon(
                Icons.shopping_bag_rounded,
                size: 22,
                color: selected ? primaryColor : hintColor,
              ),
              if (count > 0)
                Positioned(
                  top: -4,
                  right: -2,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                    decoration: BoxDecoration(
                      color: errorColor,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: whiteColor, width: 1.5),
                    ),
                    child: Text(
                      count > 9 ? "9+" : "$count",
                      style: const TextStyle(
                        fontFamily: "Manrope",
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: whiteColor,
                        height: 1.2,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  /// Bouton central « Publier » (surélevé, dégradé turquoise → bleu pétrole)
  Widget _buildPublishButton(BuildContext context) {
    return Expanded(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 0,
            right: 0,
            top: 34,
            child: InkWell(
              onTap: () => GotoReturn(context, Routes.publish, null),
              borderRadius: BorderRadius.circular(8),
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
          ),
          Positioned(
            left: 0,
            right: 0,
            top: -26,
            child: Center(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => GotoReturn(context, Routes.publish, null),
                  customBorder: const CircleBorder(),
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
            ),
          ),
        ],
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
