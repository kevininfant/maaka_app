import 'package:equatable/equatable.dart';
import '../../data/models/order_detail_model.dart';

abstract class OrderState extends Equatable {
  const OrderState();
  @override
  List<Object> get props => [];
}

class OrderInitial extends OrderState {}
class OrderLoading extends OrderState {}
class OrderError extends OrderState {
  final String message;
  const OrderError(this.message);
  @override
  List<Object> get props => [message];
}

class OrderPickupState extends OrderState {
  final OrderDetailModel order;
  const OrderPickupState(this.order);
  @override
  List<Object> get props => [order];
}

class OrderQuotationState extends OrderState {
  final OrderDetailModel order;
  const OrderQuotationState(this.order);
  @override
  List<Object> get props => [order];
}

class OrderApprovedState extends OrderState {
  final OrderDetailModel order;
  const OrderApprovedState(this.order);
  @override
  List<Object> get props => [order];
}

class OrderDeliveryState extends OrderState {
  final OrderDetailModel order;
  const OrderDeliveryState(this.order);
  @override
  List<Object> get props => [order];
}

class OrderCompletedState extends OrderState {
  final OrderDetailModel order;
  final double earnings;
  const OrderCompletedState(this.order, this.earnings);
  @override
  List<Object> get props => [order, earnings];
}
