import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../bloc/wallet_bloc.dart';
import '../../data/models/earnings_data_model.dart';

class EarningsScreen extends StatefulWidget {
  const EarningsScreen({super.key});

  @override
  State<EarningsScreen> createState() => _EarningsScreenState();
}

class _EarningsScreenState extends State<EarningsScreen> {
  @override
  void initState() {
    super.initState();
    // Load earnings when screen opens
    context.read<WalletBloc>().add(LoadEarnings());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("My Earnings", style: GoogleFonts.outfit(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 20)),
        centerTitle: false,
      ),
      body: BlocBuilder<WalletBloc, WalletState>(
        builder: (context, state) {
          if (state is WalletLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is WalletError) {
             return Center(child: Text("Error: ${state.message}", style: GoogleFonts.outfit(color: Colors.red)));
          } else if (state is WalletLoaded) {
             final data = state.earnings;
             return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // Stats Grid
                  Row(
                    children: [
                      Expanded(
                        child: _buildStatCard("Today", "₹${data.todaysEarnings.toStringAsFixed(0)}", "+12%", AppColors.salmonRed),
                        // Assuming today earnings is derived or part of data model in a real scenario
                        // For now using totalEarnings for simpler logic or derived
                         // Wait, data model has Total, Week. Let's map correctly.
                         // Mock has: totalEarnings, totalOrders, weekEarnings.
                         // I'll map Today -> Week/7 approx or just use Week for Month?
                         // Let's adjust labels to match Mock Data 
                         // "Total Earnings" -> totalEarnings
                         // "This Week" -> weekEarnings
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildStatCard("This Week", "₹${data.weekEarnings.toStringAsFixed(0)}", "+5%", Colors.black),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Bar Chart Card (Static UI for now, could be dynamic based on history)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.salmonRed.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                         Column(
                           crossAxisAlignment: CrossAxisAlignment.start,
                           children: [
                             Text("Total Deliveries", style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey.shade700)),
                             const SizedBox(height: 4),
                             Text("${data.totalOrders} Orders", style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
                           ],
                         ),
                         // Static bars
                         Row(
                           crossAxisAlignment: CrossAxisAlignment.end,
                           children: [
                             _buildBar(20, 0.4),
                             const SizedBox(width: 4),
                             _buildBar(30, 0.6),
                             const SizedBox(width: 4),
                             _buildBar(40, 1.0),
                             const SizedBox(width: 4),
                             _buildBar(25, 0.5),
                             const SizedBox(width: 4),
                             _buildBar(15, 0.3),
                           ],
                         )
                      ],
                    ),
                  ),
                   
                  const SizedBox(height: 32),

                  // History Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("History", style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold)),
                      TextButton(onPressed: () {}, child: Text("See All", style: GoogleFonts.outfit(color: AppColors.salmonRed, fontWeight: FontWeight.w600)))
                    ],
                  ),
                  const SizedBox(height: 12),

                  // History List from Data
                  if (data.history.isEmpty)
                    const Padding(padding: EdgeInsets.all(20), child: Text("No history available"))
                  else
                    ...data.history.map((item) => _buildHistoryItem(
                      Icons.local_shipping_outlined, // Generic icon
                      "Order ${item.orderId}", 
                      item.date, 
                      "₹${item.amount}", 
                      item.status, 
                      Colors.blue // Color based on something?
                    )),
                  
                  const SizedBox(height: 80),
                ],
              ),
            );
          }
          return const SizedBox.shrink(); // Initial state
        },
      ),
    );
  }

  Widget _buildStatCard(String title, String value, String percent, Color valueColor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
        border: Border.all(color: Colors.grey.shade100)
      ),
      child: Column(
        children: [
          Text(title, style: GoogleFonts.outfit(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          Text(value, style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold, color: valueColor)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.trending_up, size: 14, color: Colors.green.shade600),
                const SizedBox(width: 4),
                Text(percent, style: GoogleFonts.outfit(fontSize: 12, color: Colors.green.shade600, fontWeight: FontWeight.bold)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildBar(double height, double opacity) {
    return Container(
      width: 8,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.salmonRed.withOpacity(opacity),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(2))
      ),
    );
  }

  Widget _buildHistoryItem(IconData icon, String title, String subtitle, String price, String status, MaterialColor color) {
     final bool isProcessing = status == "Processing";
     final Color itemColor = isProcessing ? Colors.orange : Colors.green; // Logic for color based on status string
     
     return Container(
       margin: const EdgeInsets.only(bottom: 12),
       padding: const EdgeInsets.all(16),
       decoration: BoxDecoration(
         color: Colors.white,
         borderRadius: BorderRadius.circular(12),
         border: Border.all(color: Colors.grey.shade100),
       ),
       child: Opacity(
         opacity: isProcessing ? 0.7 : 1.0,
         child: Row(
           children: [
             Container(
               width: 48, height: 48,
               decoration: BoxDecoration(
                 color: itemColor.withOpacity(0.1),
                 borderRadius: BorderRadius.circular(8)
               ),
               child: Icon(icon, color: itemColor),
             ),
             const SizedBox(width: 12),
             Expanded(
               child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   Text(title, style: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 14)),
                   const SizedBox(height: 2),
                   Text(subtitle, style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
                 ],
               ),
             ),
             Column(
               crossAxisAlignment: CrossAxisAlignment.end,
               children: [
                 Text(price, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16)),
                 const SizedBox(height: 2),
                 Container(
                   padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                   decoration: BoxDecoration(
                     color: isProcessing ? Colors.orange.shade50 : Colors.green.shade50,
                     borderRadius: BorderRadius.circular(4)
                   ),
                   child: Text(status, style: GoogleFonts.outfit(fontSize: 10, color: isProcessing ? Colors.orange.shade700 : Colors.green.shade700, fontWeight: FontWeight.bold)),
                 )
               ],
             )
           ],
         ),
       ),
     );
  }
}
