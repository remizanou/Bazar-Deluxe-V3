import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/base/Functions/textTheme.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Page globale AVEC retour ──────────────────────────────────────────────
/// Utilisée par les pages secondaires (fiche produit, publication, ...) :
/// AppBar avec bouton « Retour » + titre de la page.
///
/// Exemple :
///   PageReturnWidget(
///     title: detailTitle,
///     body: ...,
///   )
class PageReturnWidget extends StatelessWidget {
  /// Contenu de la page (déjà positionné sous l'AppBar)
  final Widget body;

  /// Titre affiché dans l'AppBar
  final String? title;

  /// Remplace le titre par un widget custom
  final Widget? titleWidget;

  /// Widget d'action (à droite de l'AppBar) — ex : favori, partage
  final Widget? iconButton;
  final Widget? trailing;
  final List<Widget>? actions;

  /// Bouton flottant optionnel
  final Widget? floatingButton;

  /// Si true : demande confirmation avant de quitter la page
  final bool? returnConfirmation;

  /// Action exécutée après le retour
  final Function? returnAction;

  /// Si défini, remplace la fermeture de la page.
  /// Utilisé par les formulaires à étapes : le retour va à l'étape
  /// précédente et ne quitte la page qu'à la première étape.
  final VoidCallback? backAction;

  /// Couleur de l'AppBar (blanc par défaut, bleu nuit pour un bar contrasté)
  final Color? headColor;

  /// Padding horizontal appliqué au body
  final double? paddingHorizontal;

  /// Drawer optionnel
  final Widget? drawer;

  /// Barre de navigation optionnelle (ex : page Publier)
  final Widget? bottomNavigationBar;

  /// Affiche le libellé « Retour » à côté de la flèche
  final bool showBackLabel;

  /// Le body est-il déjà scrollable ?
  final bool resizeToAvoidBottomInset;

  const PageReturnWidget({
    super.key,
    required this.body,
    this.title,
    this.titleWidget,
    this.iconButton,
    this.trailing,
    this.actions,
    this.floatingButton,
    this.returnConfirmation,
    this.returnAction,
    this.backAction,
    this.headColor,
    this.paddingHorizontal,
    this.drawer,
    this.bottomNavigationBar,
    this.showBackLabel = true,
    this.resizeToAvoidBottomInset = true,
  });

  /// Couleur de texte de l'AppBar (blanc sur bar colorée, sinon bleu nuit)
  Color get _foreColor => headColor != null ? whiteColor : textColor;

  @override
  Widget build(BuildContext context) {
    final Color barColor = headColor ?? whiteColor;

    /// ─── Mode Edge-to-Edge ─────────────────────────────────────────────────
    /// Pas de SafeArea autour du Scaffold : la barre (AppBar) s'étend jusqu'en
    /// haut de l'écran, derrière la barre d'état (heure, réseau, Wi-Fi,
    /// batterie), comme sur WhatsApp. L'AppBar gère elle-même l'espace des
    /// icônes système, et le SafeArea interne protège le contenu en bas.
    return Scaffold(
      backgroundColor: bgColor,
      drawer: drawer,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      appBar: AppBar(
        backgroundColor: barColor,
        foregroundColor: _foreColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        leadingWidth: showBackLabel ? 104 : 64,
        leading: _BackButton(
          showLabel: showBackLabel,
          color: _foreColor,
          returnConfirmation: returnConfirmation ?? false,
          returnAction: returnAction,
          backAction: backAction,
        ),
        title: titleWidget ??
            Text(
              title ?? "",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TitleLarge(context).copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 18,
                color: _foreColor,
              ),
            ),
        titleSpacing: 0,
        centerTitle: false,
        actions: [
          ...?actions,
          iconButton ?? trailing ?? const SizedBox.shrink(),
        ],
        actionsPadding: EdgeInsets.only(right: 20),
      ),
      floatingActionButton: floatingButton,
      bottomNavigationBar: bottomNavigationBar,
      body: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: paddingHorizontal ?? 16),
          child: body,
        ),
      ),
    );
  }
}

/// Bouton retour circulaire + libellé « Retour ».
class _BackButton extends StatelessWidget {
  final bool showLabel;
  final Color color;
  final bool returnConfirmation;
  final Function? returnAction;
  final VoidCallback? backAction;

  const _BackButton({
    required this.showLabel,
    required this.color,
    required this.returnConfirmation,
    required this.returnAction,
    required this.backAction,
  });

  /// Ferme la page, ou délègue à `backAction` (retour à l'étape précédente).
  void _goBack(BuildContext context) {
    if (backAction != null) {
      backAction!();
      return;
    }
    Navigator.pop(context);
    returnAction?.call();
  }

  Future<void> _onTap(BuildContext context) async {
    if (returnConfirmation) {
      final bool? confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text(leaveTitle),
          content: const Text(leaveMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text(cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text(confirm, style: TextStyle(color: primaryColor)),
            ),
          ],
        ),
      );
      if (confirmed == true && context.mounted) {
        _goBack(context);
      }
      return;
    }

    _goBack(context);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _onTap(context),
      borderRadius: BorderRadius.circular(30),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.arrow_back_rounded, color: color, size: 24),
            if (showLabel) ...[
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  detailBackLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: "Manrope",
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
