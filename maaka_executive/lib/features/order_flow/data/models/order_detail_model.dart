class QuotationItem {
  final String itemName;
  final String brand;
  final bool isAvailable;
  final double price;

  QuotationItem({
    required this.itemName,
    required this.brand,
    this.isAvailable = true,
    this.price = 0.0,
  });

  QuotationItem copyWith({bool? isAvailable, double? price}) {
    return QuotationItem(
      itemName: itemName,
      brand: brand,
      isAvailable: isAvailable ?? this.isAvailable,
      price: price ?? this.price,
    );
  }
}

class OrderDetailModel {
  final String orderId;
  final String shopName;
  final String shopAddress;
  final String distance;
  final String customerAddress;
  final double estimatedPay;
  final List<QuotationItem> items;
  final String status; // Assigned, Arrived, QuoteSent, Approved, Delivered

  OrderDetailModel({
    required this.orderId,
    required this.shopName,
    required this.shopAddress,
    required this.distance,
    required this.customerAddress,
    required this.estimatedPay,
    required this.items,
    this.status = 'Assigned',
  });
  
  OrderDetailModel copyWith({String? status, List<QuotationItem>? items}) {
     return OrderDetailModel(
       orderId: orderId,
       shopName: shopName,
       shopAddress: shopAddress,
       distance: distance,
       customerAddress: customerAddress,
       estimatedPay: estimatedPay,
       items: items ?? this.items,
       status: status ?? this.status,
     );
  }
}
