import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/pages/AuthPage/AuthFormMixin.dart';
import 'package:bazar_deluxe_v3/pages/AuthPage/RegisterPageMixin.dart';
import 'package:flutter/widgets.dart';

/// ─── Page « Créer un compte » (page avec retour) ───────────────────────────
/// Ouverte depuis l'onglet Profil par le bouton « Créer un compte ».
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  static const String id = Routes.register;

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage>
    with AuthFormMixin<RegisterPage>, RegisterPageMixin<RegisterPage> {
  @override
  void dispose() {
    disposeAuthControllers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => buildPage(context);
}
