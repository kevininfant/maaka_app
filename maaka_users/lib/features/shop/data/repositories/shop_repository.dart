import '../datasources/mock_shop_datasource.dart';
import '../models/shop_model.dart';

class ShopRepository {
  final MockShopDatasource datasource;

  ShopRepository(this.datasource);

  Future<List<ShopModel>> getAllShops() async {
    return await datasource.getShops();
  }

  Future<List<Map<String, String>>> getProducts(String category) async {
    return await datasource.getProducts(category);
  }
}
