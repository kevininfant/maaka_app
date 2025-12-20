import 'package:equatable/equatable.dart';

abstract class OrderState extends Equatable {
  const OrderState();
  @override
  List<Object> get props => [];
}

class OrdersInitial extends OrderState {}
class OrdersLoading extends OrderState {}
class OrdersLoaded extends OrderState {
  final List<Map<String, dynamic>> orders;
  const OrdersLoaded(this.orders);
  
  @override
  List<Object> get props => [orders];
}
class OrderPlacedSuccess extends OrderState {} 
class OrderError extends OrderState {
  final String message;
  const OrderError(this.message);
}
