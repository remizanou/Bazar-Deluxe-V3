import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/pages/AuthPage/AuthFormMixin.dart';
import 'package:bazar_deluxe_v3/pages/AuthPage/RecoverAccountPageMixin.dart';
import 'package:flutter/widgets.dart';

/// ─── Page « Récupérer mon compte » (page avec retour) ──────────────────────
/// Ouverte depuis l'écran de connexion par « Mot de passe oublié ? ».
class RecoverAccountPage extends StatefulWidget {
  const RecoverAccountPage({super.key});

  static const String id = Routes.recoverAccount;

  @override
  State<RecoverAccountPage> createState() => _RecoverAccountPageState();
}

class _RecoverAccountPageState extends State<RecoverAccountPage>
    with AuthFormMixin<RecoverAccountPage>, RecoverAccountPageMixin<RecoverAccountPage> {
  @override
  void dispose() {
    disposeAuthControllers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => buildPage(context);
}
