import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/pages/AccountPage/SessionsPageMixin.dart';
import 'package:flutter/widgets.dart';

/// ─── Page « Sessions de connexion » (page avec retour) ─────────────────────
/// Ouverte depuis la carte du profil connecté (entrée dédiée).
class SessionsPage extends StatefulWidget {
  const SessionsPage({super.key});

  static const String id = Routes.sessions;

  @override
  State<SessionsPage> createState() => _SessionsPageState();
}

class _SessionsPageState extends State<SessionsPage>
    with SessionsPageMixin<SessionsPage> {
  @override
  Widget build(BuildContext context) => buildPage(context);
}
