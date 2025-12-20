import 'package:equatable/equatable.dart';

abstract class NotificationEvent extends Equatable {
  const NotificationEvent();
  @override
  List<Object> get props => [];
}

class LoadNotifications extends NotificationEvent {}

class FilterNotifications extends NotificationEvent {
  final String filter; // 'All', 'Orders', 'Promotions', 'System'
  const FilterNotifications(this.filter);
  @override
  List<Object> get props => [filter];
}

class MarkAllAsRead extends NotificationEvent {}
