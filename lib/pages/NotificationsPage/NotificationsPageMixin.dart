import 'package:bazar_deluxe_v3/base/Consts/colors.dart';
import 'package:bazar_deluxe_v3/base/Consts/strings.dart';
import 'package:bazar_deluxe_v3/blocs/notificationBloc/notification_store.dart';
import 'package:bazar_deluxe_v3/models/notificationModel.dart';
import 'package:bazar_deluxe_v3/widgets/Chips/filterChipWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Empty/emptyStateWidget.dart';
import 'package:bazar_deluxe_v3/widgets/Pages/pageReturnWidgets.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// ─── Mixin de l'écran « Notifications » ─────────────────────────────────────
/// Filtres horizontaux (Tout + catégories) au-dessus de la liste des
/// notifications. Le badge des cloches (Accueil / Compte) partage le même
/// NotificationStore : « Tout lire » les met toutes à jour d'un seul geste.
mixin NotificationsPageMixin<T extends StatefulWidget> on State<T> {
  // ─── Variables ────────────────────────────────────────────────────────────

  /// Filtre actif (null = « Tout »)
  NotificationCategory? selectedCategory;

  // ─── Functions ────────────────────────────────────────────────────────────

  /// Notifications affichées selon le filtre choisi
  List<NotificationModel> get filteredNotifications {
    final List<NotificationModel> notifications = notificationStore.items;
    if (selectedCategory == null) return notifications;
    return notifications
        .where((notification) => notification.category == selectedCategory)
        .toList();
  }

  void onCategorySelected(NotificationCategory? category) {
    setState(() => selectedCategory = category);
  }

  /// Clic sur une carte : marque la notification comme lue
  /// (prototype : aucune page de détail)
  void openNotification(NotificationModel notification) {
    notificationStore.markAsRead(notification.id);
  }

  /// Action « Tout lire » de la barre d'AppBar
  void markAllRead() {
    if (notificationStore.unreadCount == 0) {
      showMessage(notificationsAlreadyRead);
      return;
    }
    notificationStore.markAllRead();
    showMessage(notificationsMarkedAll);
  }

  /// Message de démonstration (prototype, sans serveur)
  void showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  // ─── Widgets ──────────────────────────────────────────────────────────────

  Widget buildPage(BuildContext context) {
    return PageReturnWidget(
      title: notificationsTitle,
      showBackLabel: false,
      trailing: buildMarkAllAction(context),
      body: Column(
        children: [
          buildCategories(context),
          const SizedBox(height: 14),
          Expanded(child: buildList(context)),
          // buildPrototypeNote(context),
        ],
      ),
    );
  }

  /// Action « Tout lire » (à droite de l'AppBar)
  Widget buildMarkAllAction(BuildContext context) {
    return InkWell(
      onTap: markAllRead,
      borderRadius: BorderRadius.circular(10),
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 6, vertical: 8),
        child: Text(
          notificationsMarkAll,
          style: TextStyle(
            fontFamily: "Manrope",
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
            color: primaryColor,
          ),
        ),
      ),
    );
  }

  /// Filtres horizontaux : « Tout » puis une pastille par catégorie
  Widget buildCategories(BuildContext context) {
    final List<NotificationCategory> categories = NotificationCategory.values;

    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: categories.length + 1,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          if (index == 0) {
            return FilterChipWidget(
              label: notificationsFilterAll,
              selected: selectedCategory == null,
              onTap: () => onCategorySelected(null),
            );
          }
          final NotificationCategory category = categories[index - 1];
          return FilterChipWidget(
            label: category.label,
            selected: selectedCategory == category,
            onTap: () => onCategorySelected(category),
          );
        },
      ),
    );
  }

  /// Liste des notifications (ou état vide si le filtre ne renvoie rien)
  Widget buildList(BuildContext context) {
    return ListenableBuilder(
      listenable: notificationStore,
      builder: (context, _) {
        final List<NotificationModel> notifications = filteredNotifications;

        if (notifications.isEmpty) {
          return const EmptyStateWidget(
            icon: Icons.notifications_none_rounded,
            title: notificationsEmptyTitle,
            subtitle: notificationsEmptySubtitle,
          );
        }

        return ListView.separated(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(top: 2, bottom: 8),
          itemCount: notifications.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) =>
              buildNotificationCard(notifications[index]),
        );
      },
    );
  }

  /// Carte de notification : pastille icône + titre + description + méta,
  /// avec point bleu quand elle n'est pas encore lue.
  Widget buildNotificationCard(NotificationModel notification) {
    final NotificationCategory category = notification.category;

    return Material(
      color: whiteColor,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => openNotification(notification),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor, width: 1),
            boxShadow: const [
              BoxShadow(color: shadowColor, blurRadius: 10, offset: Offset(0, 4)),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: category.softColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(category.icon, size: 21, color: category.color),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.title,
                      style: const TextStyle(
                        fontFamily: "Manrope",
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: textColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      notification.description,
                      style: const TextStyle(
                        fontFamily: "Manrope",
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        color: subTextColor,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      notification.meta,
                      style: const TextStyle(
                        fontFamily: "Manrope",
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                        color: hintColor,
                      ),
                    ),
                  ],
                ),
              ),
              if (!notification.isRead) ...[
                const SizedBox(width: 8),
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Container(
                    width: 9,
                    height: 9,
                    decoration: const BoxDecoration(
                      color: primaryColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  /// Note de bas de page : les notifications push ne sont pas connectées
  // Widget buildPrototypeNote(BuildContext context) {
  //   return const Padding(
  //     padding: EdgeInsets.only(top: 6, bottom: 10),
  //     child: Text(
  //       notificationsPrototypeNote,
  //       textAlign: TextAlign.center,
  //       style: TextStyle(
  //         fontFamily: "Manrope",
  //         fontSize: 11,
  //         fontWeight: FontWeight.w500,
  //         color: hintColor,
  //         height: 1.4,
  //       ),
  //     ),
  //   );
  // }
}
