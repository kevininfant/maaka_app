import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../shop/presentation/screens/dashboard_screen.dart'; // Navigation
import '../../../cart/presentation/screens/meat_cart_screen.dart';
import '../bloc/order_bloc.dart';
import 'review_quotation_screen.dart';

class MeatOrderHistoryScreen extends StatefulWidget {
  const MeatOrderHistoryScreen({super.key});

  @override
  State<MeatOrderHistoryScreen> createState() => _MeatOrderHistoryScreenState();
}

class _MeatOrderHistoryScreenState extends State<MeatOrderHistoryScreen> {
  int _selectedIndex = 1; // Assuming "My Lists" or similar works for Orders for now

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                
                // Content
                Expanded(
                  child: BlocBuilder<OrderBloc, OrderState>(
                    builder: (context, state) {
                       if (state is OrdersLoading) {
                         return const Center(child: CircularProgressIndicator());
                       } else if (state is OrderError) {
                         return Center(child: Text(state.message));
                       } else if (state is OrdersLoaded) {
                          if (state.orders.isEmpty) {
                            return Center(child: Text("No orders found", style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey)));
                          }
                          return SingleChildScrollView(
                            padding: const EdgeInsets.fromLTRB(20, 10, 20, 100),
                            child: Column(
                              children: [
                                ...state.orders.map((order) => Padding(
                                  padding: const EdgeInsets.only(bottom: 16),
                                  child: _buildOrderCard(
                                   emoji: order['emoji'],
                                   shopName: order['shopName'],
                                   date: order['date'],
                                   status: order['status'],
                                   statusColor: order['status'] == 'Delivered' ? Colors.green : (order['status'] == 'Cancelled' ? Colors.red : Colors.orange),
                                   actionText: order['status'] == 'Pending Quote' ? "View Quotation" : (order['status'] == 'Delivered' ? "Reorder" : "View Details"),
                                   actionPrimary: order['status'] == 'Pending Quote',
                                   itemsInfo: order['itemsInfo'],
                                   isDimmed: order['status'] == 'Cancelled',
                                 ),
                                )),
                                const SizedBox(height: 60),
                              ],
                            ),
                          );
                       }
                       return const SizedBox.shrink();
                    },
                  ),
                ),
              ],
            ),
          ),
          
          // Bottom Nav
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                 boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, -4))],
              ),
              child: _buildBottomNav(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.location_on, color: AppColors.primaryRed, size: 24),
              const SizedBox(width: 8),
              Expanded(
                child: Row(
                   children: [
                     Expanded(child: Text("Home - 12/A Green Avenue...", style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textMain), overflow: TextOverflow.ellipsis)),
                     const Icon(Icons.expand_more, size: 18, color: Colors.grey),
                   ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
             padding: const EdgeInsets.all(4),
             decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(12)),
             child: Row(
               children: [
                 Expanded(
                   child: Center(child: Text("Groceries", style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.grey.shade600))),
                 ),
                 Expanded(
                   child: Container(
                     padding: const EdgeInsets.symmetric(vertical: 8),
                     decoration: BoxDecoration(color: AppColors.primaryRed, borderRadius: BorderRadius.circular(10), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 2)]),
                     child: Center(child: Text("Meat", style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white))),
                   ),
                 ),
               ],
             ),
           ),
           const SizedBox(height: 24),
           Row(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
             crossAxisAlignment: CrossAxisAlignment.end,
             children: [
               Text("Your Orders", style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textMain)),
               Text("Filter", style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.primaryRed)),
             ],
           ),
        ],
      ),
    );
  }

  Widget _buildOrderCard({
    required String emoji,
    required String shopName,
    required String date,
    required String status,
    required Color statusColor,
    required String actionText,
    required bool actionPrimary,
    String? itemsInfo,
    bool isDimmed = false,
  }) {
    return Opacity(
      opacity: isDimmed ? 0.7 : 1.0,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2))],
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
                      width: 40, height: 40,
                      decoration: BoxDecoration(color: Colors.grey.shade100, shape: BoxShape.circle),
                      alignment: Alignment.center,
                      child: Text(emoji, style: const TextStyle(fontSize: 20)),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(shopName, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                        Text(date, style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey)),
                      ],
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                  child: Text(status, style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.bold, color: statusColor)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(height: 1),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(itemsInfo ?? (status == "Pending Quote" ? "Waiting for shop price..." : ""), style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
                if (actionPrimary)
                  ElevatedButton(
                    onPressed: () {
                         if (status == "Pending Quote") {
                            Navigator.push(context, MaterialPageRoute(builder: (_) => const ReviewQuotationScreen()));
                         }
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryRed, padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0), minimumSize: const Size(0, 36), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                    child: Text(actionText, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white)),
                  )
                else
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0), minimumSize: const Size(0, 36), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: BorderSide(color: AppColors.primaryRed))),
                    child: Text(actionText, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: isDimmed ? Colors.grey : AppColors.primaryRed)),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildBottomNav() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _buildNavItem(Icons.storefront, "Shops", 0),
        _buildNavItem(Icons.list_alt, "My Lists", 1, isSelected: true),
        // Mic Button
         Padding(
           padding: const EdgeInsets.only(bottom: 20),
           child: Column(
             mainAxisSize: MainAxisSize.min,
             children: [
               Container(
                 width: 56, height: 56,
                 decoration: BoxDecoration(
                   color: AppColors.primaryRed, 
                   shape: BoxShape.circle,
                   boxShadow: [BoxShadow(color: AppColors.primaryRed.withOpacity(0.4), blurRadius: 8)],
                 ),
                 child: const Icon(Icons.mic, color: Colors.white),
               ),
             ],
           ),
         ),
        _buildNavItem(Icons.shopping_cart, "Cart", 3),
        _buildNavItem(Icons.person, "Profile", 4),
      ],
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index, {bool isSelected = false}) {
     return GestureDetector(
       onTap: () {
         if (index == 0) {
           Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const DashboardScreen()), (route) => false);
         } else if (index == 3) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const MeatCartScreen()));
         }
         // Add other navigations as needed
       },
       child: SizedBox(
         width: 60,
         child: Column(
           mainAxisSize: MainAxisSize.min,
           children: [
             Icon(icon, color: isSelected ? AppColors.primaryRed : Colors.grey, size: 26),
             const SizedBox(height: 4),
             Text(label, style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w500, color: isSelected ? AppColors.primaryRed : Colors.grey)),
           ],
         ),
       ),
     );
  }
}
