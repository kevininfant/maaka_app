import 'package:equatable/equatable.dart';

abstract class CartState extends Equatable {
  const CartState();
  @override
  List<Object> get props => [];
}

class CartInitial extends CartState {}
class CartLoading extends CartState {}
class CartLoaded extends CartState {
  final List<Map<String, dynamic>> items;
  final double totalAmount;

  const CartLoaded({required this.items, required this.totalAmount});
  
  @override
  List<Object> get props => [items, totalAmount];
}
class CartError extends CartState {
  final String message;
  const CartError(this.message);
}

class ActiveCartsLoaded extends CartState {
  final List<Map<String, dynamic>> activeCarts;
  const ActiveCartsLoaded(this.activeCarts);
  @override
  List<Object> get props => [activeCarts];
}
