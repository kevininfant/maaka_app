import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../bloc/order_bloc.dart';
import '../bloc/order_event.dart';
import '../bloc/order_state.dart';
import '../../../../core/constants/app_colors.dart';
import 'active_delivery_screen.dart';

class QuotationApprovedScreen extends StatelessWidget {
  const QuotationApprovedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent, // Allow stack to handle visuals
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background - Static Representation of Summary Screen to simulate overlay context
          Opacity(
            opacity: 0.3,
            child: IgnorePointer(
              child: Container(
                color: Colors.white,
                child: Column(
                  children: [
                    SafeArea(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.grey.shade200))),
                        child: Row(
                          children: [
                            const Icon(Icons.arrow_back),
                            const SizedBox(width: 16),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Quotation Summary", style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 18)),
                                Text("Order ID: #ORD-4529", style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.all(16),
                        children: [
                          _buildStaticItem("Sunflower Oil", "Not Available", "₹ 110"),
                          const SizedBox(height: 16),
                          _buildStaticItem("Medimix Soap", "Not Available", "₹ 150"),
                          const SizedBox(height: 16),
                          _buildStaticItem("Aavin Milk", "Not Available", "₹ 110"),
                          const SizedBox(height: 24),
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(12)),
                            child: Column(
                              children: [
                                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("Total Price", style: GoogleFonts.outfit(fontWeight: FontWeight.bold)), Text("₹ 450", style: GoogleFonts.outfit(fontWeight: FontWeight.bold))])
                              ],
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
          
          // Modal Overlay
          Container(
             color: Colors.black.withOpacity(0.4), // Backdrop blur dim
             child: Center(
               child: Container(
                 margin: const EdgeInsets.symmetric(horizontal: 24),
                 padding: const EdgeInsets.all(24),
                 decoration: BoxDecoration(
                   color: Colors.white,
                   borderRadius: BorderRadius.circular(24),
                   boxShadow: [
                     BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10))
                   ]
                 ),
                 child: Column(
                   mainAxisSize: MainAxisSize.min,
                   children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: GestureDetector(
                          onTap: () {
                             // Theoretically close, but in this flow we prob want them to proceed mostly.
                             // Add close logic if needed, but primary action is proceed.
                          },
                          child: const Icon(Icons.close, color: Colors.grey, size: 20),
                        ),
                      ),
                      Container(
                        height: 70, width: 70,
                        decoration: BoxDecoration(
                          color: AppColors.salmonRed.withOpacity(0.1),
                          shape: BoxShape.circle
                        ),
                        child: const Center(
                          child: Icon(Icons.verified, color: AppColors.salmonRed, size: 40),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text("Quotation Approved", style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.blackprimaryapp)),
                      const SizedBox(height: 12),
                      Text(
                        "Customer has approved the quotation amount. You can proceed with the order now.",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.outfit(color: Colors.grey.shade600, fontSize: 14, height: 1.5),
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        child: BlocListener<OrderBloc, OrderState>(
                          listener: (context, state) {
                            if (state is OrderDeliveryState) {
                               Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => BlocProvider.value(
                                      value: context.read<OrderBloc>(),
                                      child: const ActiveDeliveryScreen(),
                                    )
                                ),
                               );
                            }
                          },
                          child: ElevatedButton(
                            onPressed: () {
                               context.read<OrderBloc>().add(ProceedToDelivery());
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.salmonRed,
                              elevation: 5,
                              shadowColor: AppColors.salmonRed.withOpacity(0.4),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("Proceed to Pickup", style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
                                const SizedBox(width: 8),
                                const Icon(Icons.arrow_forward, size: 20, color: Colors.white)
                              ],
                            ),
                          ),
                        ),
                      )
                   ],
                 ),
               ),
             ),
          )
        ],
      ),
    );
  }

  Widget _buildStaticItem(String name, String status, String price) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200)
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
           Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               Text(name, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16)),
               Text(status, style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
             ],
           ),
           Text(price, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16))
        ],
      ),
    );
  }
}
