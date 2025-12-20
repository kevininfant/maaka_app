import 'package:equatable/equatable.dart';
import '../../data/models/shop_model.dart';

abstract class ShopState extends Equatable {
  const ShopState();
  @override
  List<Object> get props => [];
}

class ShopInitial extends ShopState {}
class ShopLoading extends ShopState {}
class ShopLoaded extends ShopState {
  final List<ShopModel> shops;
  final String activeCategory;
  
  const ShopLoaded(this.shops, {this.activeCategory = 'Grocery'});
  
  @override
  List<Object> get props => [shops, activeCategory];
}

class ShopProductsLoaded extends ShopState {
  final List<Map<String, String>> products;
  final String category;
  
  const ShopProductsLoaded(this.products, this.category);
  
  @override
  List<Object> get props => [products, category];
}

class ShopError extends ShopState {
  final String message;
  const ShopError(this.message);
}
