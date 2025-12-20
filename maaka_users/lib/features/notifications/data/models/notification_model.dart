import 'package:equatable/equatable.dart';

class NotificationModel extends Equatable {
  final String id;
  final String title;
  final String description;
  final String time;
  final String type; // 'order', 'promotion', 'system'
  final bool isUnread;

  const NotificationModel({
    required this.id,
    required this.title,
    required this.description,
    required this.time,
    required this.type,
    required this.isUnread,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      time: json['time'],
      type: json['type'],
      isUnread: json['isUnread'],
    );
  }

  @override
  List<Object> get props => [id, title, description, time, type, isUnread];
}
