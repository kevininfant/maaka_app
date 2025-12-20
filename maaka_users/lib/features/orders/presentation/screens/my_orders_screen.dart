import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import 'review_quotation_screen.dart';
import 'live_tracking_screen.dart';
import 'order_details_screen.dart';

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundLight.withOpacity(0.95),
        elevation: 0,
        centerTitle: true,
        leading: Container(
          margin: const EdgeInsets.only(left: 8),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.textMain),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: Text("My Orders", style: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textMain)),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 8),
            child: IconButton(
              icon: const Icon(Icons.filter_list, color: AppColors.textMain),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          children: [
            _buildSection(
              title: "Active Orders",
              icon: Icons.cached,
              children: [
                _buildOrderCard(
                  storeName: "Premium Meats Co.",
                  date: "Today, 4:15 PM",
                  orderId: "#ORD-48305",
                  itemCount: "15 Items",
                  status: "Pending Quotation",
                  statusColor: Colors.yellow.shade700,
                  statusBg: Colors.yellow.shade100,
                  storeIcon: Icons.inventory_2,
                  btn1Label: "View Quotation",
                  btn1Icon: Icons.receipt_long,
                  btn1Action: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReviewQuotationScreen())),
                ),
                _buildOrderCard(
                  storeName: "Fresh Valley Organic",
                  date: "Today, 2:30 PM",
                  orderId: "#ORD-48291",
                  itemCount: "12 Items",
                  status: "Out for Delivery",
                  statusColor: Colors.blue.shade700,
                  statusBg: Colors.blue.shade100,
                  imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuA_KAIBSkZQX93e7wfhZmwQCEMRlM8WZapAmBWLZ4ysM43X5dCXzxpZVNZFUXKa1S-ZVH14FjDnl64uXELoUfxhNRLdNuj8VImN_pty7EDGxHv-S6dKwutNOGX-rbdH1CNe_L8FfUgLDruIDsUEw8Awcfpfs1M3CBv0RfZiQlyz-Uwj6euONWfLz26lOH-axvu0IEvZq-byqKry8j8M46qMXnEreeJK7jxvYuYiaupea86F9ej5-FoCLTTeZX9Vl21onA1DfV3q6bI",
                  btn1Label: "Track Order",
                  btn1Action: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LiveTrackingScreen())),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            _buildSection(
              title: "Past History",
              icon: Icons.history,
              iconColor: Colors.grey,
              children: [
                 _buildOrderCard(
                  storeName: "Daily Needs Dairy",
                  date: "Yesterday, 9:00 AM",
                  orderId: "#ORD-48210",
                  itemCount: "2 Items",
                  status: "Delivered",
                  statusColor: Colors.grey.shade600,
                  statusBg: Colors.grey.shade100,
                  imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuAUmuP8QP8fhnBRmKBZqjlrhp1rax7PRvKOJOogcQsLq4YplLVI4fnlUVbu-nqf8k5BIY_450ZCHe5vcInxuIvc0uXHawA7cO3OUxwltKAL4yT6wM17OHtdyjx0ZuC15ggWbIXkalXXM7UH-mmeosrAvHCXzD01AL6BwWoJ-lZTWuVF1BJz_9LOZ1uBz1cfdYEwo_f1gf1lA_wWt3u6BosrihazYLbQBeadves1HQDedODm4G2PIUlULzcNlb7KGHqhJ-qULwXtPfM",
                  btn1Label: "Reorder",
                  btn1IsDestructive: false,
                  btn1Action: () {},
                ),
                _buildOrderCard(
                  storeName: "Green Farm Veggies",
                  date: "Oct 20, 2023",
                  orderId: "#ORD-47992",
                  itemCount: "5 Items",
                  status: "Cancelled",
                  statusColor: Colors.red.shade700,
                  statusBg: Colors.red.shade100,
                  imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuDAaaVZvpLC3OjDi5GNjUIx4zPFTMpBIrI_gRUOoJFBs_vzR9J9X7D4FM717N3SHYT0wxZoUjjW92P7g8WhL1MGfmQvUTF2AyDM-yqVwu0-SwiOPbbLRBaaA-se8gBIspkMFRrL8oEMfgXDADenLgX6qqD51Z5Dqyw3Bbg1FI3zhOczfcJIObEEMf9c_MBzU6GPIgu6a_BtV6ae2gi7qCuD_fqww1Qbbdu4rJakuSZXd_Mv3yQEKls_AerOHMuZlhm7XcDG_QYI348",
                  btn1Label: "Reorder",
                  btn1Action: () {},
                ),
                 _buildOrderCard(
                  storeName: "Super Mart",
                  date: "Oct 15, 2023",
                  orderId: "#ORD-46211",
                  itemCount: "8 Items",
                  status: "Delivered",
                  statusColor: Colors.grey.shade600,
                  statusBg: Colors.grey.shade100,
                  storeIcon: Icons.storefront,
                  btn1Label: "Reorder",
                  btn1Action: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required IconData icon, required List<Widget> children, Color? iconColor}) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Row(
            children: [
              Icon(icon, size: 18, color: iconColor ?? AppColors.primaryGreen),
              const SizedBox(width: 8),
              Text(title, style: GoogleFonts.workSans(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey.shade500, letterSpacing: 1)),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Column(children: children),
      ],
    );
  }

  Widget _buildOrderCard({
    required String storeName,
    required String date,
    required String orderId,
    required String itemCount,
    required String status,
    required Color statusColor,
    required Color statusBg,
    String? imageUrl,
    IconData? storeIcon,
    required String btn1Label,
    IconData? btn1Icon,
    bool btn1IsDestructive = false,
    required VoidCallback btn1Action,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 48, height: 48,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade200),
                      image: imageUrl != null ? DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover) : null,
                    ),
                    child: imageUrl == null ? Center(child: Icon(storeIcon, color: Colors.grey.shade400)) : null,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(storeName, style: GoogleFonts.workSans(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.textMain)),
                      const SizedBox(height: 2),
                      Text(date, style: GoogleFonts.workSans(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey)),
                    ],
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(20)),
                child: Text(status, style: GoogleFonts.workSans(fontSize: 11, fontWeight: FontWeight.bold, color: statusColor)),
              ),
            ],
          ),
          
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     Text("ORDER NUMBER", style: GoogleFonts.workSans(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey.shade400)),
                     Text(orderId, style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textMain)),
                   ],
                ),
                Column(
                   crossAxisAlignment: CrossAxisAlignment.end,
                   children: [
                     Text("TOTAL ITEMS", style: GoogleFonts.workSans(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey.shade400)),
                     Text(itemCount, style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textMain)),
                   ],
                ),
              ],
            ),
          ),
          
          ElevatedButton(
            onPressed: btn1Action,
            style: ElevatedButton.styleFrom(
              backgroundColor: btn1Label == "Reorder" ? Colors.white : AppColors.primaryGreen,
              foregroundColor: btn1Label == "Reorder" ? AppColors.primaryGreen : AppColors.textMain,
              elevation: btn1Label == "Reorder" ? 0 : 1,
              side: btn1Label == "Reorder" ? const BorderSide(color: AppColors.primaryGreen) : BorderSide.none,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.symmetric(vertical: 10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(btn1Label, style: GoogleFonts.workSans(fontWeight: FontWeight.bold, fontSize: 13)),
                if (btn1Icon != null) ...[const SizedBox(width: 4), Icon(btn1Icon, size: 16)],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
