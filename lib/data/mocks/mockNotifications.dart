import '../../base/Consts/strings.dart';
import '../../models/notificationModel.dart';

/// ─── Données fictives : page Notifications ──────────────────────────────────
/// Les 6 premières notifications sont non lues (point bleu sur la carte).
class MockNotifications {
  MockNotifications._();

  static List<NotificationModel> initial() => const [
        NotificationModel(
          id: "n01",
          category: NotificationCategory.payments,
          title: notifPaymentRegistered,
          description: notifPaymentRegisteredDesc,
          timeLabel: notifTimeInstant,
        ),
        NotificationModel(
          id: "n02",
          category: NotificationCategory.orders,
          title: notifOrderConfirmed,
          description: notifOrderConfirmed5334,
          timeLabel: notifTimeInstant,
        ),
        NotificationModel(
          id: "n03",
          category: NotificationCategory.reservations,
          title: notifReservationSent,
          description: notifReservationSentDesc,
          timeLabel: notifTimeInstant,
        ),
        NotificationModel(
          id: "n04",
          category: NotificationCategory.reservations,
          title: notifReservationSent,
          description: notifReservationSentDesc,
          timeLabel: notifTimeInstant,
        ),
        NotificationModel(
          id: "n05",
          category: NotificationCategory.reservations,
          title: notifStatusUpdate,
          description: notifStatusUpdateDesc,
          timeLabel: notifTimeInstant,
        ),
        NotificationModel(
          id: "n06",
          category: NotificationCategory.account,
          title: notifWelcome,
          description: notifWelcomeDesc,
          timeLabel: notifTimeInstant,
        ),
        NotificationModel(
          id: "n07",
          category: NotificationCategory.orders,
          title: notifOrderConfirmed,
          description: notifOrderConfirmed2841,
          timeLabel: notifTimeToday,
          isRead: true,
        ),
        NotificationModel(
          id: "n08",
          category: NotificationCategory.payments,
          title: notifPaymentPending,
          description: notifPaymentPendingDesc,
          timeLabel: notifTimeToday,
          isRead: true,
        ),
        NotificationModel(
          id: "n09",
          category: NotificationCategory.payments,
          title: notifPaymentReminder,
          description: notifPaymentReminderDesc,
          timeLabel: notifTimeToday,
          isRead: true,
        ),
        NotificationModel(
          id: "n10",
          category: NotificationCategory.delivery,
          title: notifDeliveryUpdate,
          description: notifDeliveryUpdateDesc,
          timeLabel: notifTimeYesterday,
          isRead: true,
        ),
        NotificationModel(
          id: "n11",
          category: NotificationCategory.reservations,
          title: notifReservationReceived,
          description: notifReservationReceivedDesc,
          timeLabel: notifTimeYesterday,
          isRead: true,
        ),
        NotificationModel(
          id: "n12",
          category: NotificationCategory.messages,
          title: notifNewMessage,
          description: notifNewMessageDesc,
          timeLabel: notifTimeMonday,
          isRead: true,
        ),
        NotificationModel(
          id: "n13",
          category: NotificationCategory.reviews,
          title: notifNewQuestion,
          description: notifNewQuestionDesc,
          timeLabel: notifTimeMonday,
          isRead: true,
        ),
        NotificationModel(
          id: "n14",
          category: NotificationCategory.returns,
          title: notifReturnUpdate,
          description: notifReturnUpdateDesc,
          timeLabel: notifTimeSunday,
          isRead: true,
        ),
        NotificationModel(
          id: "n15",
          category: NotificationCategory.promotions,
          title: notifPromoOffer,
          description: notifPromoOfferDesc,
          timeLabel: notifTimeSunday,
          isRead: true,
        ),
        NotificationModel(
          id: "n16",
          category: NotificationCategory.favorites,
          title: notifFavoriteChanged,
          description: notifFavoriteChangedDesc,
          timeLabel: notifTimeSaturday,
          isRead: true,
        ),
      ];
}
