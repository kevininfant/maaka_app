import 'package:equatable/equatable.dart';

abstract class ShopEvent extends Equatable {
  const ShopEvent();
  @override
  List<Object> get props => [];
}

class LoadShopsEvent extends ShopEvent {}

class FilterShopsEvent extends ShopEvent {
  final String category; // 'Grocery' or 'Meat'
  const FilterShopsEvent(this.category);
}

class LoadProductsEvent extends ShopEvent {
  final String category;
  const LoadProductsEvent(this.category);
}
