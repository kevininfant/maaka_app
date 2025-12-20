import 'dart:async';

class MockCartDatasource {
  final List<Map<String, dynamic>> _cartItems = [];

  Future<List<Map<String, dynamic>>> getCartItems() async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate API delay
    // Return copy to pretend immutable
    return List.from(_cartItems);
  }

  Future<void> addToCart(Map<String, dynamic> item) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _cartItems.add(item);
  }

  Future<void> removeFromCart(int index) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (index >= 0 && index < _cartItems.length) {
      _cartItems.removeAt(index);
    }
  }

  Future<void> clearCart() async {
     await Future.delayed(const Duration(milliseconds: 200));
     _cartItems.clear();
  }

  Future<List<Map<String, dynamic>>> getActiveCarts() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      {
        "storeName": "Fresh Farm Market",
        "itemsCount": "3 items",
        "total": "\$24.50",
        "icon": "storefront", // Mapped to icon data in UI or Repo
        "iconColor": 0xFF4CAF50, // Color value
        "iconBg": 0xFFE8F5E9,
        "images": [
           "https://lh3.googleusercontent.com/aida-public/AB6AXuA_KAIBSkZQX93e7wfhZmwQCEMRlM8WZapAmBWLZ4ysM43X5dCXzxpZVNZFUXKa1S-ZVH14FjDnl64uXELoUfxhNRLdNuj8VImN_pty7EDGxHv-S6dKwutNOGX-rbdH1CNe_L8FfUgLDruIDsUEw8Awcfpfs1M3CBv0RfZiQlyz-Uwj6euONWfLz26lOH-axvu0IEvZq-byqKry8j8M46qMXnEreeJK7jxvYuYiaupea86F9ej5-FoCLTTeZX9Vl21onA1DfV3q6bI",
           "https://lh3.googleusercontent.com/aida-public/AB6AXuAUmuP8QP8fhnBRmKBZqjlrhp1rax7PRvKOJOogcQsLq4YplLVI4fnlUVbu-nqf8k5BIY_450ZCHe5vcInxuIvc0uXHawA7cO3OUxwltKAL4yT6wM17OHtdyjx0ZuC15ggWbIXkalXXM7UH-mmeosrAvHCXzD01AL6BwWoJ-lZTWuVF1BJz_9LOZ1uBz1cfdYEwo_f1gf1lA_wWt3u6BosrihazYLbQBeadves1HQDedODm4G2PIUlULzcNlb7KGHqhJ-qULwXtPfM",
           "https://lh3.googleusercontent.com/aida-public/AB6AXuDAaaVZvpLC3OjDi5GNjUIx4zPFTMpBIrI_gRUOoJFBs_vzR9J9X7D4FM717N3SHYT0wxZoUjjW92P7g8WhL1MGfmQvUTF2AyDM-yqVwu0-SwiOPbbLRBaaA-se8gBIspkMFRrL8oEMfgXDADenLgX6qqD51Z5Dqyw3Bbg1FI3zhOczfcJIObEEMf9c_MBzU6GPIgu6a_BtV6ae2gi7qCuD_fqww1Qbbdu4rJakuSZXd_Mv3yQEKls_AerOHMuZlhm7XcDG_QYI348"
        ],
        "moreCount": 0
      },
      {
        "storeName": "Daily Needs Store",
        "itemsCount": "5 items",
        "total": "\$48.20",
        "icon": "bakery_dining",
        "iconColor": 0xFFFB8C00,
        "iconBg": 0xFFFFF3E0,
        "images": [
           "https://lh3.googleusercontent.com/aida-public/AB6AXuAUmuP8QP8fhnBRmKBZqjlrhp1rax7PRvKOJOogcQsLq4YplLVI4fnlUVbu-nqf8k5BIY_450ZCHe5vcInxuIvc0uXHawA7cO3OUxwltKAL4yT6wM17OHtdyjx0ZuC15ggWbIXkalXXM7UH-mmeosrAvHCXzD01AL6BwWoJ-lZTWuVF1BJz_9LOZ1uBz1cfdYEwo_f1gf1lA_wWt3u6BosrihazYLbQBeadves1HQDedODm4G2PIUlULzcNlb7KGHqhJ-qULwXtPfM",
           "https://lh3.googleusercontent.com/aida-public/AB6AXuDAaaVZvpLC3OjDi5GNjUIx4zPFTMpBIrI_gRUOoJFBs_vzR9J9X7D4FM717N3SHYT0wxZoUjjW92P7g8WhL1MGfmQvUTF2AyDM-yqVwu0-SwiOPbbLRBaaA-se8gBIspkMFRrL8oEMfgXDADenLgX6qqD51Z5Dqyw3Bbg1FI3zhOczfcJIObEEMf9c_MBzU6GPIgu6a_BtV6ae2gi7qCuD_fqww1Qbbdu4rJakuSZXd_Mv3yQEKls_AerOHMuZlhm7XcDG_QYI348",
        ],
        "moreCount": 3
      }
    ];
  }
}
