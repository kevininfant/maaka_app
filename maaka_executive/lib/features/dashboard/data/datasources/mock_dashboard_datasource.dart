import 'dart:async';
import '../models/dashboard_data_model.dart';

abstract class MockDashboardDatasource {
  Future<DashboardDataModel> getDashboardData();
}

class MockDashboardDatasourceImpl implements MockDashboardDatasource {
  @override
  Future<DashboardDataModel> getDashboardData() async {
    // Simulate Service Call
    await Future.delayed(const Duration(seconds: 1));

    return DashboardDataModel(
      todaysEarnings: 450.00,
      earningsTarget: 1200.00,
      completedOrdersCount: 5,
      availableOrders: [
        OrderSnippet(
          orderId: "#12437",
          shopName: "FreshMart Supermarket",
          location: "12B, Green Park Avenue",
          distance: "3.2 km",
          estPayment: 54.00,
          timeAgo: "2 mins ago",
        ),
         OrderSnippet(
          orderId: "#12439",
          shopName: "Daily Needs Store",
          location: "45, Main Road, Indiranagar",
          distance: "1.5 km",
          estPayment: 40.00,
          timeAgo: "5 mins ago",
        ),
      ],
      recentCompleted: [
        OrderSnippet(
          orderId: "#12435",
          shopName: "Grocery World",
          location: "Delivered",
          distance: "",
          estPayment: 42.00,
          timeAgo: "10:30 AM",
        ),
      ],
    );
  }
}
