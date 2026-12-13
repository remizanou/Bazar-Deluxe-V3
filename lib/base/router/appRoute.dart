import 'package:bazar_deluxe_v3/base/router/customPageRoute.dart';
import 'package:bazar_deluxe_v3/pages/AccountPage/AccountPage.dart';
import 'package:bazar_deluxe_v3/pages/AccountPage/EditProfilePage.dart';
import 'package:bazar_deluxe_v3/pages/AccountPage/SessionsPage.dart';
import 'package:bazar_deluxe_v3/pages/AnnouncementPage/AnnouncementPage.dart';
import 'package:bazar_deluxe_v3/pages/AuthPage/LoginPage.dart';
import 'package:bazar_deluxe_v3/pages/AuthPage/RecoverAccountPage.dart';
import 'package:bazar_deluxe_v3/pages/AuthPage/RegisterPage.dart';
import 'package:bazar_deluxe_v3/pages/CartPage/CartPage.dart';
import 'package:bazar_deluxe_v3/pages/CheckoutPage/CheckoutDeliveryPage.dart';
import 'package:bazar_deluxe_v3/pages/CheckoutPage/CheckoutPaymentPage.dart';
import 'package:bazar_deluxe_v3/pages/HomePage/HomePage.dart';
import 'package:bazar_deluxe_v3/pages/NotificationsPage/NotificationsPage.dart';
import 'package:bazar_deluxe_v3/pages/OrderDetailPage/OrderDetailPage.dart';
import 'package:bazar_deluxe_v3/pages/OrdersPage/OrdersPage.dart';
import 'package:bazar_deluxe_v3/pages/ProductDetailPage/ProductDetailPage.dart';
import 'package:bazar_deluxe_v3/pages/PublishPage/PublishPage.dart';
import 'package:bazar_deluxe_v3/pages/PublishPage/PublishSuccessPage.dart';
import 'package:bazar_deluxe_v3/pages/SearchPage/SearchPage.dart';
import 'package:bazar_deluxe_v3/pages/ServiceRequestPage/ServiceRequestPage.dart';
import 'package:bazar_deluxe_v3/pages/ServiceRequestPage/ServiceRequestSuccessPage.dart';
import 'package:flutter/widgets.dart';

/// ─── Génération des routes ─────────────────────────────────────────────────
/// Toutes les navigations passent par Goto / GotoReturn (base/Functions/goTo.dart)
/// qui appellent Navigator avec les noms définis dans base/Consts/routes.dart.
///
/// `settings` est transmis à chaque CustomPageRoute : les pages lisent ainsi
/// leurs `arguments` via ModalRoute et les routes gardent leur nom (utile pour
/// les `pushNamedAndRemoveUntil` du parcours service).
class AppRouter {
  AppRouter._();

  static Route? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      /// Pages sans retour (onglets du BottomNavBar)
      case HomePage.id:
        return CustomPageRoute(
          builder: (_) => const HomePage(),
          settings: settings,
        );

      case SearchPage.id:
        return CustomPageRoute(
          builder: (_) => const SearchPage(),
          settings: settings,
        );

      case OrdersPage.id:
        return CustomPageRoute(
          builder: (_) => const OrdersPage(),
          settings: settings,
        );

      case AccountPage.id:
        return CustomPageRoute(
          builder: (_) => const AccountPage(),
          settings: settings,
        );

      /// Pages avec retour
      case NotificationsPage.id:
        // Notifications ouvertes depuis la cloche (Accueil / Compte)
        return CustomPageRoute(
          builder: (_) => const NotificationsPage(),
          settings: settings,
        );

      case CartPage.id:
        // Panier ouvert depuis l'onglet Activité
        return CustomPageRoute(
          builder: (_) => const CartPage(),
          settings: settings,
        );

      case ProductDetailPage.id:
        // arguments : {"productId": "..."} — lu via ModalRoute dans le mixin
        return CustomPageRoute(
          builder: (_) => const ProductDetailPage(),
          settings: settings,
        );

      case PublishPage.id:
        return CustomPageRoute(
          builder: (_) => const PublishPage(),
          settings: settings,
        );

      case PublishSuccessPage.id:
        return CustomPageRoute(
          builder: (_) => const PublishSuccessPage(),
          settings: settings,
        );

      case AnnouncementPage.id:
        return CustomPageRoute(
          builder: (_) => const AnnouncementPage(),
          settings: settings,
        );

      /// Parcours d'authentification (depuis l'onglet Profil)
      case LoginPage.id:
        return CustomPageRoute(
          builder: (_) => const LoginPage(),
          settings: settings,
        );

      case RegisterPage.id:
        return CustomPageRoute(
          builder: (_) => const RegisterPage(),
          settings: settings,
        );

      case RecoverAccountPage.id:
        return CustomPageRoute(
          builder: (_) => const RecoverAccountPage(),
          settings: settings,
        );

      /// Parcours du profil connecté (depuis l'onglet Compte)
      case EditProfilePage.id:
        return CustomPageRoute(
          builder: (_) => const EditProfilePage(),
          settings: settings,
        );

      case SessionsPage.id:
        return CustomPageRoute(
          builder: (_) => const SessionsPage(),
          settings: settings,
        );

      /// Parcours demande de service
      case ServiceRequestPage.id:
        // arguments : {"productId": "..."} — la prestation demandée
        return CustomPageRoute(
          builder: (_) => const ServiceRequestPage(),
          settings: settings,
        );

      case ServiceRequestSuccessPage.id:
        // arguments : récapitulatif de la demande (date, créneau, lieu...)
        return CustomPageRoute(
          builder: (_) => const ServiceRequestSuccessPage(),
          settings: settings,
        );

      /// Parcours d'achat
      case CheckoutDeliveryPage.id:
        // arguments : {"productId": "...", "quantity": 1}
        return CustomPageRoute(
          builder: (_) => const CheckoutDeliveryPage(),
          settings: settings,
        );

      case CheckoutPaymentPage.id:
        // arguments : livraison validée (productId, quantity, adresse...)
        return CustomPageRoute(
          builder: (_) => const CheckoutPaymentPage(),
          settings: settings,
        );

      case OrderDetailPage.id:
        // arguments : {"ref": "5334", "fresh": true} — suivi de commande
        return CustomPageRoute(
          builder: (_) => const OrderDetailPage(),
          settings: settings,
        );

      default:
        return CustomPageRoute(builder: (_) => const HomePage(), settings: settings);
    }
  }
}
