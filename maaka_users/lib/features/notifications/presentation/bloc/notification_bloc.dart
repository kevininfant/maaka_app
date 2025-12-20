import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/notification_repository.dart';
import '../../data/models/notification_model.dart';
import 'notification_event.dart';
import 'notification_state.dart';

export 'notification_event.dart';
export 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final NotificationRepository repository;
  List<NotificationModel> _allNotifications = [];

  NotificationBloc(this.repository) : super(NotificationInitial()) {
    on<LoadNotifications>(_onLoadNotifications);
    on<FilterNotifications>(_onFilterNotifications);
  }

  Future<void> _onLoadNotifications(LoadNotifications event, Emitter<NotificationState> emit) async {
    emit(NotificationLoading());
    try {
      _allNotifications = await repository.getNotifications();
      emit(NotificationLoaded(notifications: _allNotifications));
    } catch (e) {
      emit(const NotificationError("Failed to load notifications"));
    }
  }

  void _onFilterNotifications(FilterNotifications event, Emitter<NotificationState> emit) {
    final filter = event.filter;
    List<NotificationModel> filteredList;

    if (filter == 'All') {
      filteredList = _allNotifications;
    } else {
      // Map UI filter names to Model types
      final typeMap = {
        'Orders': 'order',
        'Promotions': 'promotion',
        'System': 'system',
      };
      final targetType = typeMap[filter];
      filteredList = _allNotifications.where((n) => n.type == targetType).toList();
    }

    emit(NotificationLoaded(notifications: filteredList, activeFilter: filter));
  }
}
