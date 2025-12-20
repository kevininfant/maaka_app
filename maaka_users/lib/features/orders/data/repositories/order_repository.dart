import '../datasources/mock_order_datasource.dart';

class OrderRepository {
  final MockOrderDatasource datasource;

  OrderRepository(this.datasource);

  Future<List<Map<String, dynamic>>> getOrders() async {
    return await datasource.getOrders();
  }

  Future<void> placeOrder(List<Map<String, dynamic>> items, String date, String time) async {
    await datasource.placeOrder(items, date, time);
  }
}
