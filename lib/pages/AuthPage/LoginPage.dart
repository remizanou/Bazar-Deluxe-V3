import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/pages/AuthPage/AuthFormMixin.dart';
import 'package:bazar_deluxe_v3/pages/AuthPage/LoginPageMixin.dart';
import 'package:flutter/widgets.dart';

/// ─── Page « Se connecter » (page avec retour) ──────────────────────────────
/// Ouverte depuis l'onglet Profil par le bouton « Se connecter ».
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  static const String id = Routes.login;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with AuthFormMixin<LoginPage>, LoginPageMixin<LoginPage> {
  @override
  void dispose() {
    disposeAuthControllers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => buildPage(context);
}
