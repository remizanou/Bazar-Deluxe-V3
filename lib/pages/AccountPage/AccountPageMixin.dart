import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Functions/goTo.dart';
import 'package:bazar_deluxe_v3/data/mocks/mockAccountData.dart';
import 'package:bazar_deluxe_v3/models/userModel.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/ContainerIconButtonWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Buttons/buttonWidget.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Mixin de la page Compte ───────────────────────────────────────────────
mixin AccountPageMixin<T extends StatefulWidget> on State<T> {
  // ─── Variables ────────────────────────────────────────────────────────────

  UserModel get user => MockAccountData.user;

  // ─── Functions ────────────────────────────────────────────────────────────

  /// Clic sur une entrée du menu (route null = bientôt disponible)
  void onMenuTap(AccountMenuItem item) {
    if (item.route != null) {
      Goto(context, item.route!);
      return;
    }
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text(comingSoon)));
  }

  /// Déconnexion avec confirmation
  Future<void> onLogout() async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text(accountTitle),
        content: const Text(accountLogoutConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text(cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text(accountLogoutYes, style: TextStyle(color: errorColor)),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text("Déconnecté — données fictives")));
    }
  }

  void onEditProfile() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text(comingSoon)));
  }

  // ─── Widgets ──────────────────────────────────────────────────────────────

  Widget buildBody(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 14),
          child: Text(
            accountTitle,
            style: TextStyle(
              fontFamily: "Manrope",
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: textColor,
              letterSpacing: -0.4,
            ),
          ),
        ),
        buildProfileCard(context),
        const SizedBox(height: 16),
        buildStats(context),
        const SizedBox(height: 16),
        buildMenu(context),
        const SizedBox(height: 20),
        ButtonWidget(
          name: accountLogout,
          icon: Icons.logout_rounded,
          variant: ButtonVariant.danger,
          onPressed: onLogout,
        ),
      ],
    );
  }

  /// Carte profil (avatar, nom, contact, édition)
  Widget buildProfileCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: publishGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Color(0x33147D98), blurRadius: 18, offset: Offset(0, 8))],
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: whiteColor,
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0x4DFFFFFF), width: 2),
            ),
            child: Center(
              child: Text(
                user.initials,
                style: const TextStyle(
                  fontFamily: "Manrope",
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: primaryColor,
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: whiteColor,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  user.phone,
                  style: const TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                    color: Color(0xCCFFFFFF),
                  ),
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    const Icon(Icons.location_on_rounded, size: 13, color: Color(0xCCFFFFFF)),
                    const SizedBox(width: 3),
                    Expanded(
                      child: Text(
                        user.city,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: "Manrope",
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          color: Color(0xCCFFFFFF),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          ContainerIconButtonWidget(
            icon: Icons.edit_rounded,
            color: whiteColor,
            backgroundColor: const Color(0x33FFFFFF),
            onTap: onEditProfile,
          ),
        ],
      ),
    );
  }

  /// Statistiques (annonces, ventes, note)
  Widget buildStats(BuildContext context) {
    return Row(
      children: [
        _StatTile(value: "${user.adsCount}", label: accountAdsCount),
        const SizedBox(width: 10),
        _StatTile(value: "${user.salesCount}", label: accountSalesCount),
        const SizedBox(width: 10),
        _StatTile(value: user.rating.toStringAsFixed(1), label: accountRating, icon: Icons.star_rounded),
      ],
    );
  }

  /// Menu du compte
  Widget buildMenu(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Column(
        children: [
          for (int i = 0; i < accountMenu.length; i++) ...[
            if (i > 0) const Divider(height: 1, indent: 56),
            InkWell(
              onTap: () => onMenuTap(accountMenu[i]),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: const BoxDecoration(
                        color: primaryLightColor,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(accountMenu[i].icon, size: 18, color: primaryColor),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        accountMenu[i].label,
                        style: const TextStyle(
                          fontFamily: "Manrope",
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: textColor,
                        ),
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded, size: 22, color: hintColor),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ─── Helpers ──────────────────────────────────────────────────────────────
}

/// Tuile statistique.
class _StatTile extends StatelessWidget {
  final String value;
  final String label;
  final IconData? icon;

  const _StatTile({required this.value, required this.label, this.icon});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor, width: 1),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 16, color: warningColor),
                  const SizedBox(width: 3),
                ],
                Text(
                  value,
                  style: const TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: primaryColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: "Manrope",
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                color: hintColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
