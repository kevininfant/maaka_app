import 'dart:async';
import '../models/order_detail_model.dart';

abstract class MockOrderDatasource {
  Future<OrderDetailModel> getOrderDetails(String orderId);
  Future<bool> sendQuotation(String orderId, List<QuotationItem> items, double total);
  Future<bool> completeDelivery(String orderId);
}

class MockOrderDatasourceImpl implements MockOrderDatasource {
  // Simulating in-memory storage for the session
  final Map<String, OrderDetailModel> _orders = {};

  MockOrderDatasourceImpl() {
    _orders['#12437'] = OrderDetailModel(
      orderId: '#12437',
      shopName: 'FreshMart Supermarket',
      shopAddress: '12th Main Road, Indiranagar',
      distance: '3.4 km',
      customerAddress: '12B, Green Park Avenue',
      estimatedPay: 54.00,
      items: [
        QuotationItem(itemName: 'Sunflower Oil (1L)', brand: 'Fortune - 1L Pouch'),
        QuotationItem(itemName: 'Medimix Soap', brand: 'Classic 18 Herbs - Pack of 2'),
        QuotationItem(itemName: 'Aavin Milk', brand: 'Blue Packet - 500ml'),
        QuotationItem(itemName: 'Aachi Masala', brand: 'Chicken Masala - 50g'),
      ],
    );
  }

  @override
  Future<OrderDetailModel> getOrderDetails(String orderId) async {
    await Future.delayed(const Duration(seconds: 1));
    if (_orders.containsKey(orderId)) {
      return _orders[orderId]!;
    }
    // Return default for demo if ID not found
    return _orders.values.first;
  }

  @override
  Future<bool> sendQuotation(String orderId, List<QuotationItem> items, double total) async {
    await Future.delayed(const Duration(seconds: 2)); // Simulate processing
    if (_orders.containsKey(orderId)) {
      _orders[orderId] = _orders[orderId]!.copyWith(status: 'Approved', items: items);
      return true;
    }
    return false;
  }

  @override
  Future<bool> completeDelivery(String orderId) async {
    await Future.delayed(const Duration(seconds: 1));
    if (_orders.containsKey(orderId)) {
      _orders[orderId] = _orders[orderId]!.copyWith(status: 'Delivered');
      return true;
    }
    return false;
  }
}
