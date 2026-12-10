import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/pages/AccountPage/AccountPageMixin.dart';
import 'package:bazar_deluxe_v3/widgets/Pages/pageWidget.dart';
import 'package:flutter/widgets.dart';

/// ─── Page Compte (onglet 3 du BottomNavBar) ────────────────────────────────
/// Profil, statistiques, menu du compte et déconnexion.
class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  static const String id = Routes.account;

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> with AccountPageMixin<AccountPage> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(
      bottomNavBarIndex: 3,
      body: buildBody(context),
    );
  }
}
