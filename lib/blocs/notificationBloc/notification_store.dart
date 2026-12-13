import 'package:flutter/widgets.dart';

import '../../data/mocks/mockNotifications.dart';
import '../../models/notificationModel.dart';

/// ─── Notifications global (état partagé entre les pages) ───────────────────
/// Source unique de vérité : la cloche de l'Accueil / du Compte et la page
/// Notifications lisent le même magasin (badge = nombre de non lues).
class NotificationStore extends ChangeNotifier {
  NotificationStore._();

  static final NotificationStore instance = NotificationStore._();

  List<NotificationModel> _items = MockNotifications.initial();

  List<NotificationModel> get items => List.unmodifiable(_items);

  /// Nombre de notifications non lues (badge de la cloche)
  int get unreadCount => _items.where((notification) => !notification.isRead).length;

  /// Marque une notification comme lue au clic (prototype : pas de page détail)
  void markAsRead(String id) {
    final int index = _items.indexWhere((notification) => notification.id == id);
    if (index < 0 || _items[index].isRead) return;
    _items[index] = _items[index].copyWith(isRead: true);
    notifyListeners();
  }

  /// Action « Tout lire » de la page Notifications
  void markAllRead() {
    if (unreadCount == 0) return;
    _items = [for (final notification in _items) notification.copyWith(isRead: true)];
    notifyListeners();
  }
}

/// Instance unique des notifications.
final NotificationStore notificationStore = NotificationStore.instance;
