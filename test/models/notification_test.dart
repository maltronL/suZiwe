import 'package:flutter_test/flutter_test.dart';
import 'package:suziwe/models/notification.dart';

void main() {
  group('AppNotification Model', () {
    test('should create from constructor', () {
      final notification = AppNotification(
        id: 'test-id',
        title: 'Test Title',
        message: 'Test Message',
        type: NotificationType.general,
        createdAt: DateTime(2024, 1, 1),
        userId: 'test-user',
      );

      expect(notification.id, 'test-id');
      expect(notification.title, 'Test Title');
      expect(notification.message, 'Test Message');
      expect(notification.type, NotificationType.general);
      expect(notification.isRead, false); // default value
    });

    test('should create from JSON', () {
      final json = {
        'id': 'test-id',
        'title': 'Test Title',
        'message': 'Test Message',
        'type': 'general',
        'createdAt': '2024-01-01T00:00:00.000',
        'isRead': true,
        'userId': 'test-user',
      };

      final notification = AppNotification.fromJson(json);

      expect(notification.id, 'test-id');
      expect(notification.title, 'Test Title');
      expect(notification.type, NotificationType.general);
      expect(notification.isRead, true);
    });

    test('should convert to JSON', () {
      final notification = AppNotification(
        id: 'test-id',
        title: 'Test Title',
        message: 'Test Message',
        type: NotificationType.general,
        createdAt: DateTime(2024, 1, 1),
        userId: 'test-user',
        isRead: true,
      );

      final json = notification.toJson();

      expect(json['id'], 'test-id');
      expect(json['title'], 'Test Title');
      expect(json['type'], 'general');
      expect(json['isRead'], true);
    });
  });
} 