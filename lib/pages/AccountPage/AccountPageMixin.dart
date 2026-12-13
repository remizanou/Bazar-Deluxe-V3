import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/routes.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Functions/goTo.dart';
import 'package:bazar_deluxe_v3/blocs/notificationBloc/notification_store.dart';
import 'package:bazar_deluxe_v3/data/mocks/mockAccountData.dart';
import 'package:bazar_deluxe_v3/models/userModel.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/ContainerIconButtonWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/buttonWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Notifications/notificationBarWidget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Mixin de la page Compte (onglet 3 du BottomNavBar) ────────────────────
/// Deux états selon la connexion (MockSession.isLoggedIn) :
///  • visiteur : carte d'accueil + « Se connecter » / « Créer un compte » ;
///  • connecté : « Mon profil » (maquette) avec la carte du profil vendeur.
mixin AccountPageMixin<T extends StatefulWidget> on State<T> {
  // ─── Navigation ───────────────────────────────────────────────────────────

  void goToLogin() => GotoReturn(context, Routes.login, null);

  void goToRegister() => GotoReturn(context, Routes.register, null);

  void goToEditProfile() => GotoReturn(context, Routes.editProfile, null);

  void goToSessions() => GotoReturn(context, Routes.sessions, null);

  /// Ouvre les notifications (page avec retour)
  void goToNotifications() => GotoReturn(context, Routes.notifications, null);

  /// Action rapide « + » : ouvre le formulaire de publication
  void goToPublish() => GotoReturn(context, Routes.publish, null);

  /// Message de démonstration (prototype, sans serveur)
  void showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  // ─── Corps (selon l'état de connexion) ────────────────────────────────────

  Widget buildBody(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: MockSession.isLoggedIn,
      builder: (context, isLoggedIn, child) =>
          isLoggedIn ? buildProfileBody(context) : buildVisitorBody(context),
    );
  }

  // ══ État visiteur ═════════════════════════════════════════════════════════

  Widget buildVisitorBody(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      children: [
        const Text(
          profileTitle,
          style: TextStyle(
            fontFamily: "Manrope",
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: textColor,
            letterSpacing: -0.4,
          ),
        ),
        const SizedBox(height: 14),
        buildWelcomeCard(context),
        const SizedBox(height: 16),
        buildAuthActions(context),
        const SizedBox(height: 16),
        buildDualSpaceCard(context),
      ],
    );
  }

  /// Carte d'accueil de l'utilisateur non connecté
  Widget buildWelcomeCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [primaryLightColor, whiteColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 74,
            height: 74,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: publishGradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Icon(Icons.person_rounded, size: 40, color: whiteColor),
          ),
          const SizedBox(height: 18),
          const Text(
            profileWelcomeTitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: textColor,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            profileWelcomeSubtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              color: subTextColor,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  /// Boutons « Se connecter » / « Créer un compte »
  Widget buildAuthActions(BuildContext context) {
    return Column(
      children: [
        ButtonWidget(
          name: profileLoginAction,
          height: 52,
          radiusValue: 14,
          fontSize: 15,
          onPressed: goToLogin,
        ),
        const SizedBox(height: 12),
        ButtonWidget(
          name: profileRegisterAction,
          variant: ButtonVariant.light,
          height: 52,
          radiusValue: 14,
          fontSize: 15,
          onPressed: goToRegister,
        ),
      ],
    );
  }

  /// Carte « Un compte, deux espaces »
  Widget buildDualSpaceCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.swap_horiz_rounded, size: 20, color: primaryColor),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  profileDualSpaceTitle,
                  style: const TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            profileDualSpaceSubtitle,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: subTextColor,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }

  // ══ État connecté « Mon profil » ══════════════════════════════════════════

  Widget buildProfileBody(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      children: [
        buildHeader(context),
        const SizedBox(height: 14),
        buildProfileCard(context),
        const SizedBox(height: 16),
        buildSessionsEntry(context),
        const SizedBox(height: 16),
        const NotificationBarWidget(message: profileUpdatedToast),
      ],
    );
  }

  /// En-tête : titre « Mon profil » + cloche de notifications
  Widget buildHeader(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Text(
            profileConnectedTitle,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: textColor,
              letterSpacing: -0.4,
            ),
          ),
        ),
        ListenableBuilder(
          listenable: notificationStore,
          builder: (context, _) => ContainerIconButtonWidget(
            icon: Icons.notifications_none_rounded,
            height: 42,
            width: 42,
            iconSize: 22,
            color: textColor,
            backgroundColor: whiteColor,
            borderColor: borderColor,
            badge: notificationStore.unreadCount,
            onTap: goToNotifications,
          ),
        ),
      ],
    );
  }

  /// Carte du profil vendeur
  Widget buildProfileCard(BuildContext context) {
    final UserModel user = MockAccountData.user;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: borderColor, width: 1),
        boxShadow: const [
          BoxShadow(color: shadowColor, blurRadius: 18, offset: Offset(0, 8)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildIdentityRow(user),
          const SizedBox(height: 18),
          Text(
            user.name,
            style: const TextStyle(
              fontFamily: "Manrope",
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: textColor,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            user.username,
            style: const TextStyle(
              fontFamily: "Manrope",
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              color: subTextColor,
            ),
          ),
          const SizedBox(height: 12),
          buildCategoryBadge(user.category),
          const SizedBox(height: 10),
          const Text(
            profileSellerLabel,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: subTextColor,
            ),
          ),
          const SizedBox(height: 16),
          buildInfoRow(Icons.link_rounded, user.website),
          buildInfoRow(Icons.call_rounded, user.phone),
          buildInfoRow(Icons.mail_rounded, user.email),
          buildInfoRow(Icons.location_on_rounded, user.city),
          const SizedBox(height: 12),
          buildProfileActions(context),
          const SizedBox(height: 12),
          ButtonWidget(
            name: profileDashboardAction,
            icon: Icons.grid_view_rounded,
            height: 50,
            radiusValue: 14,
            fontSize: 14.5,
            onPressed: () => showMessage(comingSoon),
          ),
          const SizedBox(height: 14),
          const Center(
            child: Text(
              profileViewsNote,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: "Manrope",
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: hintColor,
              ),
            ),
          ),
          const SizedBox(height: 16),
          buildQuickActions(context),
        ],
      ),
    );
  }

  /// Avatar circulaire + statistiques (Articles / Abonnés / Suivis)
  Widget buildIdentityRow(UserModel user) {
    return Row(
      children: [
        Container(
          width: 84,
          height: 84,
          decoration: const BoxDecoration(
            color: primaryColor,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.person_rounded, size: 44, color: whiteColor),
        ),
        const SizedBox(width: 18),
        Expanded(
          child: Row(
            children: [
              Expanded(child: buildStat(user.adsCount, profileStatAds)),
              Expanded(child: buildStat(user.followersCount, profileStatFollowers)),
              Expanded(child: buildStat(user.followingCount, profileStatFollowing)),
            ],
          ),
        ),
      ],
    );
  }

  /// Colonne d'une statistique du profil
  Widget buildStat(int value, String label) {
    return Column(
      children: [
        Text(
          "$value",
          style: const TextStyle(
            fontFamily: "Manrope",
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: textColor,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: const TextStyle(
            fontFamily: "Manrope",
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
            color: subTextColor,
          ),
        ),
      ],
    );
  }

  /// Pastille de catégorie (ex. « Mode »)
  Widget buildCategoryBadge(String category) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: primaryLightColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        category,
        style: const TextStyle(
          fontFamily: "Manrope",
          fontSize: 12.5,
          fontWeight: FontWeight.w700,
          color: primaryColor,
        ),
      ),
    );
  }

  /// Ligne d'information (icône + valeur)
  Widget buildInfoRow(IconData icon, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, size: 17, color: primaryColor),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: "Manrope",
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
                color: subTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Boutons « Modifier » et « Partager »
  Widget buildProfileActions(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ButtonWidget(
            name: profileEditAction,
            icon: Icons.edit_rounded,
            height: 50,
            radiusValue: 14,
            fontSize: 14.5,
            onPressed: goToEditProfile,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ButtonWidget(
            name: profileShareAction,
            icon: Icons.share_rounded,
            variant: ButtonVariant.light,
            height: 50,
            radiusValue: 14,
            fontSize: 14.5,
            onPressed: () => showMessage(comingSoon),
          ),
        ),
      ],
    );
  }

  /// Actions rapides : publier « + » et favoris « ★ »
  Widget buildQuickActions(BuildContext context) {
    return Row(
      children: [
        ContainerIconButtonWidget(
          icon: Icons.add_rounded,
          height: 50,
          width: 50,
          iconSize: 24,
          color: whiteColor,
          backgroundColor: primaryColor,
          onTap: goToPublish,
        ),
        const SizedBox(width: 14),
        ContainerIconButtonWidget(
          icon: Icons.star_rounded,
          height: 50,
          width: 50,
          iconSize: 24,
          color: primaryColor,
          backgroundColor: primaryLightColor,
          onTap: () => showMessage(comingSoon),
        ),
      ],
    );
  }

  /// Entrée « Sessions de connexion »
  Widget buildSessionsEntry(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: goToSessions,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              const Icon(Icons.devices_rounded, size: 20, color: primaryColor),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  profileSessionsAction,
                  style: TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
              ),
              const Icon(Icons.chevron_right_rounded, size: 22, color: hintColor),
            ],
          ),
        ),
      ),
    );
  }
}
