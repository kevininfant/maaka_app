import '../datasources/mock_cart_datasource.dart';

class CartRepository {
  final MockCartDatasource datasource;

  CartRepository(this.datasource);

  Future<List<Map<String, dynamic>>> getCartItems() async {
    return await datasource.getCartItems();
  }

  Future<void> addToCart(Map<String, dynamic> item) async {
    await datasource.addToCart(item);
  }

  Future<void> removeFromCart(int index) async {
    await datasource.removeFromCart(index);
  }

  Future<void> clearCart() async {
    await datasource.clearCart();
  }

  Future<List<Map<String, dynamic>>> getActiveCarts() async {
    return await datasource.getActiveCarts();
  }
}
