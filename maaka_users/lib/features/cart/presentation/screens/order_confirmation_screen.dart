import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../shop/presentation/screens/dashboard_screen.dart';
import '../../../orders/presentation/screens/review_quotation_screen.dart';
import '../../../orders/presentation/screens/live_tracking_screen.dart';
import '../../../orders/presentation/screens/order_details_screen.dart';

class OrderConfirmationScreen extends StatefulWidget {
  const OrderConfirmationScreen({super.key});

  @override
  State<OrderConfirmationScreen> createState() => _OrderConfirmationScreenState();
}

class _OrderConfirmationScreenState extends State<OrderConfirmationScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _scaleAnimation = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 300), // Space for fixed footer
            child: Column(
              children: [
                const SizedBox(height: 60),
                
                // Success Animation
                ScaleTransition(
                  scale: _scaleAnimation,
                  child: Container(
                    width: 96, height: 96,
                    decoration: BoxDecoration(color: AppColors.primaryGreen.withOpacity(0.2), shape: BoxShape.circle),
                    child: const Icon(Icons.check_circle, size: 48, color: AppColors.primaryGreen),
                  ),
                ),
                
                const SizedBox(height: 24),
                Text("Order Placed Successfully!", textAlign: TextAlign.center, style: GoogleFonts.workSans(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Text("Thanks for shopping with us, Alex. Your groceries are on the way.", textAlign: TextAlign.center, style: GoogleFonts.workSans(fontSize: 16, color: Colors.grey.shade600, height: 1.5)),
                ),
                
                const SizedBox(height: 32),
                
                // Order Info Cards
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      _buildInfoCard(Icons.receipt_long, "Order Number", "#ORD-48291"),
                      const SizedBox(width: 12),
                      _buildInfoCard(Icons.local_shipping, "Est. Delivery", "Today, 5-6 PM"),
                    ],
                  ),
                ),
                
                const SizedBox(height: 32),
                
                // Items List
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Items in this order", style: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                      Text("12 Items", style: GoogleFonts.workSans(fontWeight: FontWeight.bold, color: AppColors.primaryGreen)),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                
                _buildItemRow("Fresh Organic Apples", "4 kg", "https://lh3.googleusercontent.com/aida-public/AB6AXuA_KAIBSkZQX93e7wfhZmwQCEMRlM8WZapAmBWLZ4ysM43X5dCXzxpZVNZFUXKa1S-ZVH14FjDnl64uXELoUfxhNRLdNuj8VImN_pty7EDGxHv-S6dKwutNOGX-rbdH1CNe_L8FfUgLDruIDsUEw8Awcfpfs1M3CBv0RfZiQlyz-Uwj6euONWfLz26lOH-axvu0IEvZq-byqKry8j8M46qMXnEreeJK7jxvYuYiaupea86F9ej5-FoCLTTeZX9Vl21onA1DfV3q6bI"),
                _buildItemRow("Full Cream Milk", "2 bottles", "https://lh3.googleusercontent.com/aida-public/AB6AXuAUmuP8QP8fhnBRmKBZqjlrhp1rax7PRvKOJOogcQsLq4YplLVI4fnlUVbu-nqf8k5BIY_450ZCHe5vcInxuIvc0uXHawA7cO3OUxwltKAL4yT6wM17OHtdyjx0ZuC15ggWbIXkalXXM7UH-mmeosrAvHCXzD01AL6BwWoJ-lZTWuVF1BJz_9LOZ1uBz1cfdYEwo_f1gf1lA_wWt3u6BosrihazYLbQBeadves1HQDedODm4G2PIUlULzcNlb7KGHqhJ-qULwXtPfM"),
                _buildItemRow("Mixed Farm Vegetables", "1 pack", "https://lh3.googleusercontent.com/aida-public/AB6AXuDAaaVZvpLC3OjDi5GNjUIx4zPFTMpBIrI_gRUOoJFBs_vzR9J9X7D4FM717N3SHYT0wxZoUjjW92P7g8WhL1MGfmQvUTF2AyDM-yqVwu0-SwiOPbbLRBaaA-se8gBIspkMFRrL8oEMfgXDADenLgX6qqD51Z5Dqyw3Bbg1FI3zhOczfcJIObEEMf9c_MBzU6GPIgu6a_BtV6ae2gi7qCuD_fqww1Qbbdu4rJakuSZXd_Mv3yQEKls_AerOHMuZlhm7XcDG_QYI348"),
                
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid), // Dashed border simplification
                  ),
                  alignment: Alignment.center,
                  child: Text("+9 more items", style: GoogleFonts.workSans(fontWeight: FontWeight.bold, color: Colors.grey)),
                ),
              ],
            ),
          ),
          
          // Fixed Bottom
          Positioned(
            left: 0, right: 0, bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.backgroundLight,
                border: Border(top: BorderSide(color: Colors.grey.shade200)),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -4))],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildActionButton(context, "Track Order", Icons.map, AppColors.primaryGreen, AppColors.textMain, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LiveTrackingScreen()))),
                  const SizedBox(height: 12),
                  _buildActionButton(context, "Review Quotation", Icons.request_quote, AppColors.textMain, Colors.white, isDark: true, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReviewQuotationScreen()))),
                  const SizedBox(height: 12),
                  _buildActionButton(context, "View Order Details", null, Colors.transparent, AppColors.textMain, isOutlined: true, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => OrderDetailsScreen(orderId: "#ORD-48291", storeName: "Fresh Valley Organic", status: "Confirmed", date: "Today, 2:30 PM")))),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () => _navigateToDashboard(context),
                    child: Text("Continue Shopping", style: GoogleFonts.workSans(fontWeight: FontWeight.bold, color: Colors.grey)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToDashboard(BuildContext context) {
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const DashboardScreen()), (route) => false);
  }

  Widget _buildInfoCard(IconData icon, String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [Icon(icon, size: 20, color: AppColors.primaryGreen), const SizedBox(width: 8), Text(label, style: GoogleFonts.workSans(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey))]),
            const SizedBox(height: 8),
            Text(value, style: GoogleFonts.workSans(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.textMain)),
          ],
        ),
      ),
    );
  }

  Widget _buildItemRow(String name, String qty, String imgUrl) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade100)),
      child: Row(
        children: [
          Container(width: 60, height: 60, decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), image: DecorationImage(image: NetworkImage(imgUrl), fit: BoxFit.cover))),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: GoogleFonts.workSans(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.textMain)),
                Text("Qty: $qty", style: GoogleFonts.workSans(fontSize: 13, color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, String label, IconData? icon, Color bg, Color fg, {bool isOutlined = false, bool isDark = false, VoidCallback? onTap}) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: onTap ?? () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: isOutlined ? Colors.transparent : bg,
          foregroundColor: fg,
          elevation: isOutlined ? 0 : 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: isOutlined ? BorderSide(color: Colors.grey.shade300) : BorderSide.none),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[Icon(icon, color: fg), const SizedBox(width: 8)],
            Text(label, style: GoogleFonts.workSans(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
