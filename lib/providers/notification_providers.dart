import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/notification_service.dart';
import '../models/notification.dart';
import 'auth_providers.dart';

final notificationServiceProvider = Provider<NotificationService>((ref) {
  final userId = ref.watch(currentUserProvider).value?.uid;
  return NotificationService(userId: userId ?? '');
});

final notificationsProvider = StreamProvider<List<AppNotification>>((ref) {
  final service = ref.watch(notificationServiceProvider);
  return service.watchNotifications();
});

final unreadNotificationsCountProvider = Provider<int>((ref) {
  final notifications = ref.watch(notificationsProvider).value ?? [];
  return notifications.where((notification) => !notification.isRead).length;
}); 