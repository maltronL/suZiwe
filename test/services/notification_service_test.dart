import 'package:flutter_test/flutter_test.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:suziwe/services/notification_service.dart';
import 'package:suziwe/models/notification.dart';

void main() {
  late FakeFirebaseFirestore fakeFirestore;
  late NotificationService notificationService;
  late AppNotification testNotification;

  setUp(() {
    fakeFirestore = FakeFirebaseFirestore();
    notificationService = NotificationService(
      userId: 'test-user',
      firestore: fakeFirestore,
    );
    testNotification = AppNotification(
      id: 'test-id',
      title: 'Test Notification',
      message: 'Test Message',
      type: NotificationType.general,
      createdAt: DateTime.now(),
      userId: 'test-user',
    );
  });

  group('NotificationService', () {
    test('should watch notifications stream', () async {
      await fakeFirestore
          .collection('notifications')
          .doc(testNotification.id)
          .set(testNotification.toJson());

      final stream = notificationService.watchNotifications();
      
      expect(
        stream,
        emits(isA<List<AppNotification>>().having(
          (list) => list.length,
          'has one notification',
          1,
        )),
      );
    });

    test('should mark notification as read', () async {
      await fakeFirestore
          .collection('notifications')
          .doc(testNotification.id)
          .set(testNotification.toJson());

      await notificationService.markAsRead(testNotification.id);

      final doc = await fakeFirestore
          .collection('notifications')
          .doc(testNotification.id)
          .get();

      expect(doc.data()?['isRead'], true);
    });

    test('should mark all notifications as read', () async {
      await fakeFirestore
          .collection('notifications')
          .doc('1')
          .set(testNotification.toJson());

      await fakeFirestore
          .collection('notifications')
          .doc('2')
          .set(testNotification.toJson());

      await notificationService.markAllAsRead();

      final snapshot = await fakeFirestore
          .collection('notifications')
          .where('userId', isEqualTo: 'test-user')
          .get();

      for (var doc in snapshot.docs) {
        expect(doc.data()['isRead'], true);
      }
    });

    test('should delete notification', () async {
      await fakeFirestore
          .collection('notifications')
          .doc(testNotification.id)
          .set(testNotification.toJson());

      await notificationService.deleteNotification(testNotification.id);

      final doc = await fakeFirestore
          .collection('notifications')
          .doc(testNotification.id)
          .get();

      expect(doc.exists, false);
    });

    test('should clear all notifications', () async {
      await fakeFirestore
          .collection('notifications')
          .doc('1')
          .set(testNotification.toJson());

      await fakeFirestore
          .collection('notifications')
          .doc('2')
          .set(testNotification.toJson());

      await notificationService.clearAllNotifications();

      final snapshot = await fakeFirestore
          .collection('notifications')
          .where('userId', isEqualTo: 'test-user')
          .get();

      expect(snapshot.docs.isEmpty, true);
    });

    test('should handle errors when user is not authenticated', () {
      final unauthenticatedService = NotificationService(
        firestore: fakeFirestore,
        userId: '',
      );
      
      expect(
        unauthenticatedService.watchNotifications(),
        emits(isEmpty),
      );
    });
  });
}
