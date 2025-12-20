import '../models/notification_model.dart';
import 'dart:async';

class MockNotificationDatasource {
  Future<List<NotificationModel>> getNotifications() async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate API delay
    return [
      const NotificationModel(
        id: '1',
        title: 'Order #1234 Shipped',
        description: 'Your package is on its way! Track it now to see when it arrives.',
        time: '2m',
        type: 'order',
        isUnread: true,
      ),
      const NotificationModel(
        id: '2',
        title: 'Flash Sale',
        description: '50% off all shoes for the next hour. Don\'t miss out!',
        time: '1h',
        type: 'promotion',
        isUnread: true,
      ),
      const NotificationModel(
        id: '3',
        title: 'Order #1230 Delivered',
        description: 'Your order has been delivered successfully to your front porch.',
        time: 'Yesterday',
        type: 'order',
        isUnread: false,
      ),
      const NotificationModel(
        id: '4',
        title: 'New Login Detected',
        description: 'New login detected from Chrome on Windows.',
        time: 'Yesterday',
        type: 'system',
        isUnread: false,
      ),
      const NotificationModel(
        id: '5',
        title: 'Review your purchase',
        description: 'How did you like your Nike Air Max? Leave a review.',
        time: '3d ago',
        type: 'system',
        isUnread: false,
      ),
    ];
  }
}
