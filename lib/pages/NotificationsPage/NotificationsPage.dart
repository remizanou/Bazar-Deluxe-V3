import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/pages/NotificationsPage/NotificationsPageMixin.dart';
import 'package:flutter/widgets.dart';

/// ─── Page « Notifications » (page avec retour) ──────────────────────────────
/// Ouverte depuis la cloche de l'Accueil et de la page Compte.
class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  static const String id = Routes.notifications;

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage>
    with NotificationsPageMixin<NotificationsPage> {
  @override
  Widget build(BuildContext context) => buildPage(context);
}
