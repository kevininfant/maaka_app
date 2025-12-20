import 'dart:async';

class MockOrderDatasource {
  final List<Map<String, dynamic>> _orders = [
    // Initial Mock Data
    {
      "emoji": "🥩",
      "shopName": "Maaka Meat Shop",
      "date": "Oct 25, 2023 • #ORD-2483",
      "status": "Pending Quote",
      "itemsInfo": "Waiting for shop price...",
    },
    {
      "emoji": "🍗",
      "shopName": "Fresh Cuts Meat Shop",
      "date": "Oct 24, 2023 • #ORD-2482",
      "status": "Delivered",
      "itemsInfo": "2 Items • Delivered safely",
    },
     {
      "emoji": "🍖",
      "shopName": "City Butchers",
      "date": "Oct 20, 2023 • #ORD-2480",
      "status": "Cancelled",
      "itemsInfo": "Item out of stock",
    },
     {
      "emoji": "🥓",
      "shopName": "Organic Meats Co.",
      "date": "Oct 15, 2023 • #ORD-2411",
      "status": "Delivered",
      "itemsInfo": "1 Item • Delivered safely",
    },
  ];

  Future<List<Map<String, dynamic>>> getOrders() async {
    await Future.delayed(const Duration(seconds: 1));
    return List.from(_orders);
  }

  Future<void> placeOrder(List<Map<String, dynamic>> items, String date, String time) async {
    await Future.delayed(const Duration(seconds: 2));
    // Implementation: Add a new mock order to _orders
    _orders.insert(0, {
      "emoji": "📦", // Default emoji for new order
      "shopName": "Maaka Meat Shop", // Default shop
      "date": "$date ($time) • #ORD-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}",
      "status": "Pending Quote",
      "itemsInfo": "${items.length} Items • Order Placed",
    });
  }
}
