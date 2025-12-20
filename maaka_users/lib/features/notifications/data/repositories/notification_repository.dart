import '../datasources/mock_notification_datasource.dart';
import '../models/notification_model.dart';

class NotificationRepository {
  final MockNotificationDatasource _datasource = MockNotificationDatasource();

  Future<List<NotificationModel>> getNotifications() async {
    return await _datasource.getNotifications();
  }
}
