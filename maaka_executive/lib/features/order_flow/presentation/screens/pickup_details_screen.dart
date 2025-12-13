import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../bloc/order_bloc.dart';
import '../bloc/order_event.dart';
import '../bloc/order_state.dart';
import '../../../../core/constants/app_colors.dart';
import 'quotation_summary_screen.dart';

class PickupDetailsScreen extends StatefulWidget {
  final String orderId;
  const PickupDetailsScreen({super.key, required this.orderId});

  @override
  State<PickupDetailsScreen> createState() => _PickupDetailsScreenState();
}

class _PickupDetailsScreenState extends State<PickupDetailsScreen> {
  bool _isExpanded = true; 

  @override
  void initState() {
    super.initState();
    context.read<OrderBloc>().add(LoadOrder(widget.orderId));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrderBloc, OrderState>(
      listener: (context, state) {
        if (state is OrderQuotationState) {
          Navigator.push(
            context,
            MaterialPageRoute(
               builder: (_) => BlocProvider.value(
                 value: context.read<OrderBloc>(),
                 child: QuotationSummaryScreen(order: state.order),
               )
            ),
          );
        }
      },
      builder: (context, state) {
        if (state is OrderLoading) {
           return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        if (state is OrderPickupState) {
          final order = state.order;
          return Scaffold(
            backgroundColor: const Color(0xFFF8F9FA),
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              centerTitle: false,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Order #${order.orderId}", style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: AppColors.blackprimaryapp, fontSize: 18)),
                  Text("Pickup from ${order.shopName}", style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
                ],
              ),
              leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.black), onPressed: () => Navigator.pop(context)),
              actions: [
                Container(
                  margin: const EdgeInsets.only(right: 16),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                  child: Text(order.status, style: GoogleFonts.outfit(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 12)),
                )
              ],
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                   // Map Section
                   ClipRRect(
                     borderRadius: BorderRadius.circular(16),
                     child: SizedBox(
                       height: 180,
                       width: double.infinity,
                       child: Stack(
                         children: [
                           // Placeholder for map image
                           Container(
                             decoration: BoxDecoration(
                               color: Colors.grey.shade200,
                               image: const DecorationImage(
                                 image: NetworkImage('https://maps.googleapis.com/maps/api/staticmap?center=12.9716,77.5946&zoom=14&size=400x200&sensor=false&key=YOUR_API_KEY'), // Placeholder
                                 fit: BoxFit.cover
                               )
                             ),
                           ),
                           // Red gradient overlay as per image
                           Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    const Color(0xFFE57373).withOpacity(0.4),
                                    Colors.transparent,
                                    const Color(0xFFE57373).withOpacity(0.4),
                                  ]
                                )
                              ),
                           ),
                           Center(
                             child: Container(
                               padding: const EdgeInsets.all(8),
                               decoration: BoxDecoration(color: Colors.white.withOpacity(0.8), shape: BoxShape.circle),
                               child: Container(
                                 padding: const EdgeInsets.all(8),
                                 decoration: const BoxDecoration(color: AppColors.salmonRed, shape: BoxShape.circle),
                                 child: const Icon(Icons.store, color: Colors.white, size: 20),
                               ),
                             ),
                           ),
                           Positioned(
                             bottom: 12,
                             left: 12,
                             right: 12,
                             child: Container(
                               padding: const EdgeInsets.all(12),
                               decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                               child: Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                 children: [
                                   Row(
                                     children: [
                                       Container(
                                         padding: const EdgeInsets.all(8),
                                         decoration: BoxDecoration(color: Colors.blue.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                                         child: const Icon(Icons.near_me, color: Colors.blue, size: 16),
                                       ),
                                       const SizedBox(width: 8),
                                       Column(
                                         crossAxisAlignment: CrossAxisAlignment.start,
                                         children: [
                                           Text(order.distance, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14)),
                                           Text("~ 8 mins drive", style: GoogleFonts.outfit(fontSize: 10, color: Colors.grey)),
                                         ],
                                       ),
                                     ],
                                   ),
                                   
                                   ElevatedButton.icon(
                                     onPressed: () {}, 
                                     icon: const Text("Navigate", style: TextStyle(fontWeight: FontWeight.bold)),
                                     label: const Icon(Icons.navigation, size: 14), // Using label for icon to put it on right
                                     style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.salmonRed,
                                        foregroundColor: Colors.white,
                                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))
                                     ),
                                   )
                                 ],
                               ),
                             ),
                           )
                         ],
                       ),
                     ),
                   ),
                   const SizedBox(height: 20),
                   
                   // Store Info Card
                   Container(
                     padding: const EdgeInsets.all(16),
                     decoration: BoxDecoration(
                       color: Colors.white,
                       borderRadius: BorderRadius.circular(16),
                       boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
                     ),
                     child: Column(
                       children: [
                         Row(
                           children: [
                             ClipRRect(
                               borderRadius: BorderRadius.circular(8),
                               child: Image.network(
                                 'https://via.placeholder.com/50', // Store Image Placeholder
                                 width: 50, height: 50, fit: BoxFit.cover,
                                 errorBuilder: (c,o,s) => Container(height: 50, width: 50, color: Colors.grey.shade200, child: const Icon(Icons.store)),
                               ),
                             ),
                             const SizedBox(width: 12),
                             Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(order.shopName, style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16)),
                                  Text(order.shopAddress, style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
                                ],
                              ),
                             ),
                             Container(
                               padding: const EdgeInsets.all(8),
                               decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), shape: BoxShape.circle),
                               child: const Icon(Icons.phone, color: Colors.green, size: 20),
                             )
                           ],
                         ),
                         const SizedBox(height: 16),
                         const Divider(),
                         const SizedBox(height: 12),
                         Row(
                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                           children: [
                             Column(
                               crossAxisAlignment: CrossAxisAlignment.start,
                               children: [
                                 Text("PICKUP BY", style: GoogleFonts.outfit(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
                                 const SizedBox(height: 4),
                                 Text("10:45 AM", style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14)),
                               ],
                             ),
                             Column(
                               crossAxisAlignment: CrossAxisAlignment.start,
                               children: [
                                 Text("TOTAL ITEMS", style: GoogleFonts.outfit(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
                                 const SizedBox(height: 4),
                                 Text("${order.items.length} Items", style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14)),
                               ],
                             ),
                           ],
                         )
                       ],
                     ),
                   ),
                   
                   const SizedBox(height: 20),
                   
                   // Order Summary Card
                   Container(
                     padding: const EdgeInsets.all(16),
                     decoration: BoxDecoration(
                       color: Colors.white,
                       borderRadius: BorderRadius.circular(16),
                       boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
                     ),
                     child: Column(
                       children: [
                         InkWell(
                            onTap: () => setState(() => _isExpanded = !_isExpanded),
                            child: Row(
                             children: [
                               const Icon(Icons.receipt_long_outlined, color: AppColors.salmonRed),
                               const SizedBox(width: 8),
                               Text("Order Summary", style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16)),
                               const Spacer(),
                               Icon(_isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down)
                             ],
                           ),
                         ),
                         if (_isExpanded) ...[
                           const SizedBox(height: 20),
                           ...order.items.map((item) => Padding(
                             padding: const EdgeInsets.only(bottom: 16.0),
                             child: Row(
                               crossAxisAlignment: CrossAxisAlignment.start,
                               children: [
                                 Container(
                                   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                   decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(4)),
                                   child: Text("1x", style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold)),
                                 ),
                                 const SizedBox(width: 12),
                                 Expanded(
                                   child: Column(
                                     crossAxisAlignment: CrossAxisAlignment.start,
                                     children: [
                                       Text(item.itemName, style: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 14)),
                                       Text(item.brand, style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
                                     ],
                                   ),
                                 ),
                                 Text("₹${item.price.toInt()}", style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14))
                               ],
                             ),
                           )),
                           
                           const Divider(height: 30),
                           Row(
                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                             children: [
                               Text("Total Amount To Pay", style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14)),
                               Text("₹${order.estimatedPay.toInt()}", style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: AppColors.salmonRed, fontSize: 18)),
                             ],
                           ),
                         ]
                       ],
                     ),
                   ),
                   
                   const SizedBox(height: 20),
                   
                   // Instruction Card
                   Container(
                     padding: const EdgeInsets.all(16),
                     decoration: BoxDecoration(color: const Color(0xFFFFFBE6), borderRadius: BorderRadius.circular(16)), // Yellowish
                     child: Row(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         const Icon(Icons.info, color: Color(0xFFD48806), size: 20),
                         const SizedBox(width: 12),
                         Expanded(
                           child: Column(
                             crossAxisAlignment: CrossAxisAlignment.start,
                             children: [
                               Text("INSTRUCTION", style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold, color: const Color(0xFF875800))),
                               const SizedBox(height: 4),
                               Text("Verify all items before leaving the store. Call the customer if items are missing.", style: GoogleFonts.outfit(fontSize: 14, color: const Color(0xFF593E00), height: 1.4))
                             ],
                           ),
                         )
                       ],
                     ),
                   ),
                   const SizedBox(height: 80), // Bottom padding
                ],
              ),
            ),
            bottomSheet: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))]
              ),
              child: SafeArea(
                child: Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context), 
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 52),
                          side: BorderSide(color: Colors.grey.shade300),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))
                        ),
                        child: Text("Cancel", style: GoogleFonts.outfit(color: Colors.black, fontWeight: FontWeight.w600)),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        onPressed: () {
                           context.read<OrderBloc>().add(ConfirmArrival());
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.salmonRed,
                          minimumSize: const Size(double.infinity, 52),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Arrived at Pickup", style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16)),
                            const SizedBox(width: 8),
                            const Icon(Icons.check_circle, size: 20)
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          );
        }
        return const Scaffold(body: Center(child: Text("Something went wrong")));
      },
    );
  }
}
