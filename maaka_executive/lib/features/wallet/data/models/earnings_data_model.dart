class EarningsDataModel {
  final double totalEarnings;
  final double todaysEarnings;
  final int totalOrders;
  final double weekEarnings;
  final List<EarningHistoryItem> history;

  EarningsDataModel({
    required this.totalEarnings,
    required this.todaysEarnings,
    required this.totalOrders,
    required this.weekEarnings,
    required this.history,
  });
}

class EarningHistoryItem {
  final String orderId;
  final String date;
  final double amount;
  final String status;

  EarningHistoryItem({
    required this.orderId,
    required this.date,
    required this.amount,
    required this.status,
  });
}
