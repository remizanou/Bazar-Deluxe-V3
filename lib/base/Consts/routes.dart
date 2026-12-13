/// ─── Noms de routes de l'application ───────────────────────────────────────
/// Utilisées avec Goto / GotoReturn (voir base/Functions/goTo.dart)
class Routes {
  Routes._();

  /// Pages sans retour (onglets du BottomNavBar)
  static const String home = "/home";
  static const String search = "/search";
  static const String orders = "/orders";
  static const String account = "/account";

  /// Panier (accessible depuis l'onglet Activité)
  static const String cart = "/cart";

  /// Pages avec retour
  static const String notifications = "/notifications";
  static const String productDetail = "/productDetail";
  static const String publish = "/publish";
  static const String publishSuccess = "/publishSuccess";
  static const String myAnnouncement = "/myAnnouncement";

  /// Parcours d'authentification (depuis l'onglet Profil)
  static const String login = "/login";
  static const String register = "/register";
  static const String recoverAccount = "/recoverAccount";

  /// Parcours du profil connecté (depuis l'onglet Compte)
  static const String editProfile = "/editProfile";
  static const String sessions = "/sessions";

  /// Parcours demande de service (fiche service → formulaire → suivi)
  static const String serviceRequest = "/serviceRequest";
  static const String serviceRequestSuccess = "/serviceRequestSuccess";

  /// Parcours d'achat (fiche produit → livraison → paiement → suivi)
  static const String checkoutDelivery = "/checkoutDelivery";
  static const String checkoutPayment = "/checkoutPayment";
  static const String orderDetail = "/orderDetail";

  /// Liste des onglets : index du BottomNavBar -> route
  static const List<String> tabs = [home, search, orders, account];
}
