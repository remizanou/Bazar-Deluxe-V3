import 'package:bazar_deluxe_v3/base/router/customPageRoute.dart';
import 'package:bazar_deluxe_v3/pages/AccountPage/AccountPage.dart';
import 'package:bazar_deluxe_v3/pages/AnnouncementPage/AnnouncementPage.dart';
import 'package:bazar_deluxe_v3/pages/CartPage/CartPage.dart';
import 'package:bazar_deluxe_v3/pages/HomePage/HomePage.dart';
import 'package:bazar_deluxe_v3/pages/ProductDetailPage/ProductDetailPage.dart';
import 'package:bazar_deluxe_v3/pages/PublishPage/PublishPage.dart';
import 'package:bazar_deluxe_v3/pages/PublishPage/PublishPreviewPage.dart';
import 'package:bazar_deluxe_v3/pages/PublishPage/PublishSuccessPage.dart';
import 'package:bazar_deluxe_v3/pages/SearchPage/SearchPage.dart';
import 'package:flutter/widgets.dart';

/// ─── Génération des routes ─────────────────────────────────────────────────
/// Toutes les navigations passent par Goto / GotoReturn (base/Functions/goTo.dart)
/// qui appellent Navigator avec les noms définis dans base/Consts/routes.dart.
class AppRouter {
  AppRouter._();

  static Route? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      /// Pages sans retour (onglets du BottomNavBar)
      case HomePage.id:
        return CustomPageRoute(builder: (_) => const HomePage());

      case SearchPage.id:
        return CustomPageRoute(builder: (_) => const SearchPage());

      case CartPage.id:
        return CustomPageRoute(builder: (_) => const CartPage());

      case AccountPage.id:
        return CustomPageRoute(builder: (_) => const AccountPage());

      /// Pages avec retour
      case ProductDetailPage.id:
        // arguments : {"productId": "..."} — lu via ModalRoute dans le mixin
        return CustomPageRoute(builder: (_) => const ProductDetailPage());

      case PublishPage.id:
        return CustomPageRoute(builder: (_) => const PublishPage());

      case PublishPreviewPage.id:
        // arguments : typeId, title, category, price, description, photos
        return CustomPageRoute(
          builder: (_) => const PublishPreviewPage(),
          settings: settings,
        );

      case PublishSuccessPage.id:
        return CustomPageRoute(builder: (_) => const PublishSuccessPage());

      case AnnouncementPage.id:
        return CustomPageRoute(builder: (_) => const AnnouncementPage());

      default:
        return CustomPageRoute(builder: (_) => const HomePage());
    }
  }
}
