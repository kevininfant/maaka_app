import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../bloc/order_bloc.dart';
import '../bloc/order_event.dart';
import '../bloc/order_state.dart';
import '../../../../core/constants/app_colors.dart';
import 'delivery_completion_screen.dart';

class DeliveryDetailScreen extends StatelessWidget {
  const DeliveryDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrderBloc, OrderState>(
      listener: (context, state) {
        if (state is OrderCompletedState) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
               builder: (_) => BlocProvider.value(
                 value: context.read<OrderBloc>(),
                 child: const DeliveryCompletionScreen(),
               )
            ),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: Stack(
             children: [
               // Simulated Map Background (Top 55%)
               Positioned(
                 top: 0, left: 0, right: 0, height: MediaQuery.of(context).size.height * 0.55,
                 child: Stack(
                   children: [
                     Image.network(
                       'https://maps.googleapis.com/maps/api/staticmap?center=12.9716,77.5946&zoom=14&size=400x600&sensor=false&key=YOUR_API_KEY',
                       fit: BoxFit.cover,
                       width: double.infinity,
                       height: double.infinity,
                       errorBuilder: (c, o, s) => Container(color: const Color(0xFFE5E7EB)),
                     ),
                     // Overlay tint
                     Container(color: Colors.white.withOpacity(0.2)),
                     
                     // Simulated Path SVG 
                     CustomPaint(size: Size.infinite, painter: _DetailRoutePainter()),

                     // Back Button
                     Positioned(
                       top: 50, left: 24,
                       child: InkWell(
                         onTap: () => Navigator.pop(context),
                         child: Container(
                           padding: const EdgeInsets.all(12),
                           decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8)]),
                           child: const Icon(Icons.arrow_back, color: Colors.black87, size: 20),
                         ),
                       ),
                     ),

                     // Help Button
                     Positioned(
                       top: 50, right: 24,
                       child: Container(
                         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                         decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8)]),
                         child: Row(
                           children: [
                             const Icon(Icons.help_outline, color: AppColors.salmonRed, size: 16),
                             const SizedBox(width: 4),
                             Text("Help", style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87)),
                           ],
                         ),
                       ),
                     )
                   ],
                 ),
               ),

               // Bottom Card (Bottom 52%)
               Positioned(
                 bottom: 0, left: 0, right: 0,
                 height: MediaQuery.of(context).size.height * 0.52,
                 child: Container(
                   decoration: BoxDecoration(
                     color: Colors.white,
                     borderRadius: const BorderRadius.only(topLeft: Radius.circular(32), topRight: Radius.circular(32)),
                     boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, -4))]
                   ),
                   child: Column(
                     children: [
                       // Drag Handle
                       Center(
                         child: Container(
                           margin: const EdgeInsets.symmetric(vertical: 12),
                           width: 48, height: 6,
                           decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(3)),
                         ),
                       ),
                       
                       Expanded(
                         child: ListView(
                           padding: const EdgeInsets.fromLTRB(24, 8, 24, 100), // Bottom padding for fixed button
                           children: [
                             // Stats
                             Row(
                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                               children: [
                                 Column(
                                   crossAxisAlignment: CrossAxisAlignment.start,
                                   children: [
                                     Text("15 mins", style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black)),
                                     Text("Estimated arrival", style: GoogleFonts.outfit(fontSize: 14, color: Colors.grey)),
                                   ],
                                 ),
                                 Column(
                                   crossAxisAlignment: CrossAxisAlignment.end,
                                   children: [
                                     Text("3.2 km", style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black)),
                                     Text("Distance", style: GoogleFonts.outfit(fontSize: 14, color: Colors.grey)),
                                   ],
                                 )
                               ],
                             ),
                             
                             const SizedBox(height: 32),
                             
                             // Timeline
                             Stack(
                               children: [
                                 // Vertical Line
                                 Positioned(
                                   left: 7, top: 20, bottom: 20,
                                   child: Container(
                                     width: 2,
                                     decoration: const BoxDecoration(
                                        border: Border(left: BorderSide(color: Colors.grey, width: 2, style: BorderStyle.none)) // Simplified dashed line
                                     ),
                                     child: CustomPaint(painter: _DashedLineVerticalPainter()),
                                   ),
                                 ),
                                 Column(
                                   children: [
                                     // Pickup Item (Completed)
                                     Row(
                                       crossAxisAlignment: CrossAxisAlignment.start,
                                       children: [
                                         Container(
                                           width: 16, height: 16,
                                           decoration: BoxDecoration(
                                             color: Colors.grey.shade300,
                                             shape: BoxShape.circle,
                                             border: Border.all(color: Colors.white, width: 2)
                                           ),
                                         ),
                                         const SizedBox(width: 16),
                                         Expanded(
                                           child: Opacity(
                                             opacity: 0.5,
                                             child: Column(
                                               crossAxisAlignment: CrossAxisAlignment.start,
                                               children: [
                                                 Text("PICKUP", style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1)),
                                                  const SizedBox(height: 4),
                                                 Text("FreshMart Supermarket", style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black)),
                                                 Text("12:30 PM • Completed", style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
                                               ],
                                             ),
                                           ),
                                         )
                                       ],
                                     ),
                                     const SizedBox(height: 32),
                                     // Delivery Item (Active)
                                     Row(
                                       crossAxisAlignment: CrossAxisAlignment.start,
                                       children: [
                                          Container(
                                           width: 20, height: 20,
                                           decoration: const BoxDecoration(
                                             color: AppColors.salmonRed,
                                             shape: BoxShape.circle,
                                             boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))]
                                           ),
                                           child: Center(
                                             child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)),
                                           ),
                                         ),
                                         const SizedBox(width: 16),
                                         Expanded(
                                           child: Column(
                                             crossAxisAlignment: CrossAxisAlignment.start,
                                             children: [
                                               Text("DELIVERY", style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.salmonRed, letterSpacing: 1)),
                                               const SizedBox(height: 4),
                                               Text("Home - Arjun Kumar", style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black)),
                                               const SizedBox(height: 4),
                                               Text("No. 45, Gandhi Street, Velachery, Chennai", style: GoogleFonts.outfit(fontSize: 14, color: Colors.grey, height: 1.4)),
                                             ],
                                           ),
                                         )
                                       ],
                                     )
                                   ],
                                 )
                               ],
                             ),
                             
                             const SizedBox(height: 32),
                             
                             // Actions Grid
                             Row(
                               children: [
                                 Expanded(
                                   child: Container(
                                     padding: const EdgeInsets.symmetric(vertical: 16),
                                     decoration: BoxDecoration(
                                       color: Colors.green.shade50,
                                       borderRadius: BorderRadius.circular(16),
                                       border: Border.all(color: Colors.green.shade100)
                                     ),
                                     child: Row(
                                       mainAxisAlignment: MainAxisAlignment.center,
                                       children: [
                                         Icon(Icons.call, color: Colors.green.shade600, size: 20),
                                         const SizedBox(width: 8),
                                         Text("Call Customer", style: GoogleFonts.outfit(fontWeight: FontWeight.w600, color: Colors.green.shade600))
                                       ],
                                     ),
                                   ),
                                 ),
                                 const SizedBox(width: 16),
                                 Expanded(
                                   child: Container(
                                     padding: const EdgeInsets.symmetric(vertical: 16),
                                     decoration: BoxDecoration(
                                       color: Colors.blue.shade50,
                                       borderRadius: BorderRadius.circular(16),
                                        border: Border.all(color: Colors.blue.shade100)
                                     ),
                                     child: Row(
                                       mainAxisAlignment: MainAxisAlignment.center,
                                       children: [
                                         Icon(Icons.near_me, color: Colors.blue.shade600, size: 20),
                                         const SizedBox(width: 8),
                                         Text("Navigate", style: GoogleFonts.outfit(fontWeight: FontWeight.w600, color: Colors.blue.shade600))
                                       ],
                                     ),
                                   ),
                                 ),
                               ],
                             ),
                             
                             const SizedBox(height: 16),
                             
                             // Order Summary
                             Container(
                               padding: const EdgeInsets.all(16),
                               decoration: BoxDecoration(
                                 color: Colors.grey.shade50,
                                 borderRadius: BorderRadius.circular(16),
                                 border: Border.all(color: Colors.grey.shade200)
                               ),
                               child: Column(
                                 children: [
                                   Row(
                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                     children: [
                                       Text("Order Summary", style: GoogleFonts.outfit(fontWeight: FontWeight.w600, color: Colors.black)),
                                       Container(
                                         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                         decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(4)),
                                         child: Text("ID: 40984121", style: GoogleFonts.outfit(fontSize: 10, color: Colors.grey.shade700)),
                                       )
                                     ],
                                   ),
                                   const SizedBox(height: 12),
                                   _buildSummaryItem("Sunflower Oil (1L)", "x1"),
                                   const SizedBox(height: 8),
                                   _buildSummaryItem("Aavin Milk (500ml)", "x2"),
                                   const SizedBox(height: 12),
                                   const Divider(),
                                   const SizedBox(height: 12),
                                   Row(
                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                     children: [
                                       Text("Total to collect", style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
                                       Text("₹ 400.00", style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black)),
                                     ],
                                   )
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
               
               // Fixed Bottom Button
               Positioned(
                 bottom: 0, left: 0, right: 0,
                 child: Container(
                   padding: const EdgeInsets.all(24),
                   decoration: BoxDecoration(
                     color: Colors.white,
                     boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))]
                   ),
                   child: SafeArea(
                     top: false,
                     child: ElevatedButton(
                        onPressed: () {
                           context.read<OrderBloc>().add(CompleteOrder());
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.salmonRed,
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          elevation: 8,
                          shadowColor: AppColors.salmonRed.withOpacity(0.4)
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.check_circle, color: Colors.white),
                            const SizedBox(width: 8),
                            Text("Mark as Delivered", style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                          ],
                        ),
                      ),
                   ),
                 ),
               )
             ],
           ),
        );
      },
    );
  }

  Widget _buildSummaryItem(String name, String qty) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
             Container(width: 6, height: 6, decoration: BoxDecoration(color: Colors.grey.shade400, shape: BoxShape.circle)),
             const SizedBox(width: 8),
             Text(name, style: GoogleFonts.outfit(fontSize: 14, color: Colors.grey.shade700)),
          ],
        ),
        Text(qty, style: GoogleFonts.outfit(fontWeight: FontWeight.w600, color: Colors.black)),
      ],
    );
  }
}

class _DetailRoutePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Custom painting for the path in the map
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DashedLineVerticalPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    double dashHeight = 4, dashSpace = 3, startY = 0;
    final paint = Paint()..color = Colors.grey.shade300..strokeWidth = 2;
    while (startY < size.height) {
      canvas.drawLine(Offset(0, startY), Offset(0, startY + dashHeight), paint);
      startY += dashHeight + dashSpace;
    }
  }
  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
