import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/pages/AccountPage/EditProfilePageMixin.dart';
import 'package:flutter/widgets.dart';

/// ─── Page « Modifier le profil » (page avec retour) ────────────────────────
/// Ouverte depuis la carte du profil connecté (bouton « Modifier »).
class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  static const String id = Routes.editProfile;

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage>
    with EditProfilePageMixin<EditProfilePage> {
  @override
  void dispose() {
    disposeEditProfileControllers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => buildPage(context);
}
