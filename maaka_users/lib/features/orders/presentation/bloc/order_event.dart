import 'package:equatable/equatable.dart';

abstract class OrderEvent extends Equatable {
  const OrderEvent();
  @override
  List<Object> get props => [];
}

class LoadOrders extends OrderEvent {}

class PlaceOrder extends OrderEvent {
  final List<Map<String, dynamic>> items;
  final String date;
  final String time;
  const PlaceOrder(this.items, {required this.date, required this.time});
}
