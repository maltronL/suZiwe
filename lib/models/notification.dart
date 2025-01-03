import 'package:flutter/material.dart';

class AppNotification {
  final String id;
  final String title;
  final String message;
  final NotificationType type;
  final DateTime createdAt;
  final bool isRead;
  final String? actionData;
  final String userId;

  AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.createdAt,
    required this.userId,
    this.isRead = false,
    this.actionData,
  });

  factory AppNotification.fromJson(Map<String, dynamic> json) {
    return AppNotification(
      id: json['id'] as String,
      title: json['title'] as String,
      message: json['message'] as String,
      type: NotificationType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => NotificationType.general,
      ),
      createdAt: DateTime.parse(json['createdAt'] as String),
      isRead: json['isRead'] as bool? ?? false,
      actionData: json['actionData'] as String?,
      userId: json['userId'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'message': message,
    'type': type.name,
    'createdAt': createdAt.toIso8601String(),
    'isRead': isRead,
    'actionData': actionData,
    'userId': userId,
  };

  AppNotification copyWith({
    String? title,
    String? message,
    NotificationType? type,
    DateTime? createdAt,
    bool? isRead,
    String? actionData,
  }) {
    return AppNotification(
      id: id,
      title: title ?? this.title,
      message: message ?? this.message,
      type: type ?? this.type,
      createdAt: createdAt ?? this.createdAt,
      isRead: isRead ?? this.isRead,
      actionData: actionData ?? this.actionData,
      userId: userId,
    );
  }
}

enum NotificationType {
  general,
  rate,
  budget,
  shopping,
  security;

  IconData get icon {
    switch (this) {
      case NotificationType.general:
        return Icons.notifications_outlined;
      case NotificationType.rate:
        return Icons.currency_exchange;
      case NotificationType.budget:
        return Icons.account_balance_wallet_outlined;
      case NotificationType.shopping:
        return Icons.shopping_cart_outlined;
      case NotificationType.security:
        return Icons.security_outlined;
    }
  }

  Color get color {
    switch (this) {
      case NotificationType.general:
        return Colors.grey;
      case NotificationType.rate:
        return Colors.blue;
      case NotificationType.budget:
        return Colors.green;
      case NotificationType.shopping:
        return Colors.orange;
      case NotificationType.security:
        return Colors.red;
    }
  }

  String get label {
    switch (this) {
      case NotificationType.general:
        return 'General';
      case NotificationType.rate:
        return 'Exchange Rate';
      case NotificationType.budget:
        return 'Budget';
      case NotificationType.shopping:
        return 'Shopping';
      case NotificationType.security:
        return 'Security';
    }
  }
} 