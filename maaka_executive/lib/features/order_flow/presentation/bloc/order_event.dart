import 'package:equatable/equatable.dart';
import '../../data/models/order_detail_model.dart';

abstract class OrderEvent extends Equatable {
  const OrderEvent();
  @override
  List<Object> get props => [];
}

class LoadOrder extends OrderEvent {
  final String orderId;
  const LoadOrder(this.orderId);
  @override
  List<Object> get props => [orderId];
}

class ConfirmArrival extends OrderEvent {}

class SubmitQuotation extends OrderEvent {
  final List<QuotationItem> items;
  final double totalAmount;
  const SubmitQuotation(this.items, this.totalAmount);
  @override
  List<Object> get props => [items, totalAmount];
}

class ProceedToDelivery extends OrderEvent {} 

class CompleteOrder extends OrderEvent {}
