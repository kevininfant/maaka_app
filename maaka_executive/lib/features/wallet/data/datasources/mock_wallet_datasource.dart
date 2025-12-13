import 'dart:async';
import '../models/earnings_data_model.dart';

abstract class MockWalletDatasource {
  Future<EarningsDataModel> getEarningsData();
}

class MockWalletDatasourceImpl implements MockWalletDatasource {
  @override
  Future<EarningsDataModel> getEarningsData() async {
    await Future.delayed(const Duration(seconds: 1)); // Mock API delay

    return EarningsDataModel(
      totalEarnings: 24500.0,
      todaysEarnings: 1200.0,
      totalOrders: 42,
      weekEarnings: 8400.0,
      history: [
        EarningHistoryItem(orderId: "#12437", date: "Today, 10:30 AM", amount: 54.00, status: "Completed"),
        EarningHistoryItem(orderId: "#12435", date: "Yesterday, 4:15 PM", amount: 42.00, status: "Completed"),
        EarningHistoryItem(orderId: "#12432", date: "Oct 12, 11:00 AM", amount: 65.50, status: "Completed"),
        EarningHistoryItem(orderId: "#12430", date: "Oct 11, 09:30 AM", amount: 38.00, status: "Completed"),
      ],
    );
  }
}
