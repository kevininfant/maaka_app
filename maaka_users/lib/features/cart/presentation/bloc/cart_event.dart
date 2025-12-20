import 'package:equatable/equatable.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();
  @override
  List<Object> get props => [];
}

class LoadCart extends CartEvent {}

class AddToCart extends CartEvent {
  final Map<String, dynamic> item;
  const AddToCart(this.item);
}

class RemoveFromCart extends CartEvent {
  final int index;
  const RemoveFromCart(this.index);
}

class ClearCart extends CartEvent {}

class LoadActiveCarts extends CartEvent {}
