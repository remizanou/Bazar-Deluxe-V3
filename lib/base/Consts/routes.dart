/// ─── Noms de routes de l'application ───────────────────────────────────────
/// Utilisées avec Goto / GotoReturn (voir base/Functions/goTo.dart)
class Routes {
  Routes._();

  /// Pages sans retour (onglets du BottomNavBar)
  static const String home = "/home";
  static const String search = "/search";
  static const String cart = "/cart";
  static const String account = "/account";

  /// Pages avec retour
  static const String productDetail = "/productDetail";
  static const String publish = "/publish";
  static const String publishPreview = "/publishPreview";
  static const String publishSuccess = "/publishSuccess";
  static const String myAnnouncement = "/myAnnouncement";

  /// Liste des onglets : index du BottomNavBar -> route
  static const List<String> tabs = [home, search, cart, account];
}
