class OrderSnippet {
  final String orderId;
  final String shopName;
  final String location;
  final String distance;
  final double estPayment;
  final String timeAgo;

  OrderSnippet({
    required this.orderId,
    required this.shopName,
    required this.location,
    required this.distance,
    required this.estPayment,
    required this.timeAgo,
  });
}

class DashboardDataModel {
  final double todaysEarnings;
  final double earningsTarget;
  final int completedOrdersCount;
  final List<OrderSnippet> availableOrders;
  final List<OrderSnippet> recentCompleted; // Reusing OrderSnippet for simplicity

  DashboardDataModel({
    required this.todaysEarnings,
    required this.earningsTarget,
    required this.completedOrdersCount,
    required this.availableOrders,
    required this.recentCompleted,
  });
}
