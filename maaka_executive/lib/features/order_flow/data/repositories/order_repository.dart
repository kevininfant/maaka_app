import '../datasources/mock_order_datasource.dart';
import '../models/order_detail_model.dart';

class OrderRepository {
  final MockOrderDatasource datasource;

  OrderRepository(this.datasource);

  Future<OrderDetailModel> getOrder(String orderId) => datasource.getOrderDetails(orderId);
  
  Future<bool> submitQuotation(String orderId, List<QuotationItem> items, double total) => 
      datasource.sendQuotation(orderId, items, total);
      
  Future<bool> markDelivered(String orderId) => datasource.completeDelivery(orderId);
}
