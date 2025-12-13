import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart'; // Ensure this is available or use Material Icons
import '../bloc/order_bloc.dart';
import '../bloc/order_event.dart';
import '../bloc/order_state.dart';
import '../../../../core/constants/app_colors.dart';
import 'delivery_completion_screen.dart';
import 'delivery_detail_screen.dart';
import 'dart:ui' as ui;

class ActiveDeliveryScreen extends StatelessWidget {
  const ActiveDeliveryScreen({super.key});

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
              // Map Background Simulation
              Container(
                width: double.infinity,
                height: double.infinity,
                color: const Color(0xFFE5E7EB), // bg-gray-200
                child: Stack(
                  children: [
                    // Placeholder for actual map image tiles
                    Image.network(
                      'https://maps.googleapis.com/maps/api/staticmap?center=12.9716,77.5946&zoom=14&size=400x800&sensor=false&key=YOUR_API_KEY',
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                      errorBuilder: (c, o, s) => Container(color: const Color(0xFFE5E7EB)),
                    ),
                    
                    // Road Path Visualization (Simulated SVG)
                     CustomPaint(
                        size: Size.infinite,
                        painter: _RoutePathPainter(),
                     ),

                    // Markers
                    Positioned(
                      top: 150,
                      left: 125,
                      child: _buildMarker(Icons.local_shipping, AppColors.salmonRed),
                    ),
                    Positioned(
                      bottom: 350,
                      right: 60,
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: Colors.black.withOpacity(0.7), borderRadius: BorderRadius.circular(4)),
                            child: Text("Client: John Doe", style: GoogleFonts.outfit(color: Colors.white, fontSize: 10)),
                          ),
                          const Icon(Icons.location_on, color: AppColors.salmonRed, size: 48),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Top Bar
              Positioned(
                top: 50,
                left: 20,
                right: 20,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildCircleButton(Icons.arrow_back, () => Navigator.pop(context)),
                    _buildCircleButton(Icons.my_location, () {}),
                  ],
                ),
              ),

              // Bottom Sheet
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
                    boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(0, -5))]
                  ),
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(height: 6, width: 48, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(3))),
                      const SizedBox(height: 24),
                      
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => BlocProvider.value(
                                value: context.read<OrderBloc>(),
                                child: const DeliveryDetailScreen(),
                              )
                            ) 
                          );
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Ongoing Delivery", style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.blackprimaryapp)),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Text("Order #439281", style: GoogleFonts.outfit(color: Colors.grey)),
                                    const SizedBox(width: 8),
                                    Container(height: 4, width: 4, decoration: const BoxDecoration(color: Colors.grey, shape: BoxShape.circle)),
                                    const SizedBox(width: 8),
                                    Text("Cash on Delivery", style: GoogleFonts.outfit(color: AppColors.salmonRed, fontWeight: FontWeight.w600)),
                                    const SizedBox(width: 8),
                                    const Icon(Icons.info_outline, size: 16, color: Colors.blue) // Visual cue
                                  ],
                                )
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text("₹ 450", style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.blackprimaryapp)),
                                Text("To Collect", style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
                              ],
                            )
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 24),
                      
                      Row(
                        children: [
                          Expanded(child: _buildInfoCard(Icons.timelapse, "Est. Time", "15 min", Colors.teal)),
                          const SizedBox(width: 16),
                          Expanded(child: _buildInfoCard(Icons.directions, "Distance", "3.2 km", AppColors.salmonRed)),
                        ],
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Timeline
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: Column(
                          children: [
                            _buildTimelineItem(isFirst: true, title: "FreshMart Supermarket", subtitle: "12, Green Park Avenue, T. Nagar", color: Colors.teal),
                            Container(
                              margin: const EdgeInsets.only(left: 9),
                              height: 20,
                              decoration: BoxDecoration(
                                border: Border(left: BorderSide(color: Colors.grey.shade300, width: 2, style: BorderStyle.none)) // Simulating dotted
                              ),
                             child: CustomPaint(painter: _DashedLineVerticalPainter()),
                            ),
                             _buildTimelineItem(isLast: true, title: "Home Delivery - John", subtitle: "45, Kakani Street, Velachery", color: AppColors.salmonRed),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 24),
                      
                      Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: OutlinedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.call, color: Colors.black),
                              label: Text("Call", style: GoogleFonts.outfit(color: Colors.black, fontWeight: FontWeight.w600)),
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                side: BorderSide(color: Colors.grey.shade300)
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            flex: 2,
                            child: ElevatedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.navigation, color: Colors.white),
                              label: Text("Navigate", style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.w600)),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.salmonRed,
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                            ),
                          )
                        ],
                      ),
                      
                      const SizedBox(height: 16),
                      TextButton(
                        onPressed: () {
                           context.read<OrderBloc>().add(CompleteOrder());
                        },
                        child: Text("Arrived at Location? Mark as reached", style: GoogleFonts.outfit(color: Colors.grey, fontWeight: FontWeight.w500)),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  Widget _buildMarker(IconData icon, Color color) {
    return Container(
      width: 48, height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4))]
      ),
      child: Icon(icon, color: color),
    );
  }

  Widget _buildCircleButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 40, height: 40,
        decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8)]),
        child: Icon(icon, color: Colors.black87, size: 20),
      ),
    );
  }

  Widget _buildInfoCard(IconData icon, String label, String value, Color iconColor) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: iconColor),
              const SizedBox(width: 4),
              Text(label, style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: 20.0),
            child: Text(value, style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.blackprimaryapp)),
          )
        ],
      ),
    );
  }

  Widget _buildTimelineItem({required String title, required String subtitle, required Color color, bool isFirst = false, bool isLast = false}) {
     return Row(
       crossAxisAlignment: CrossAxisAlignment.start,
       children: [
         Column(
           children: [
             Container(
               width: 20, height: 20,
               decoration: BoxDecoration(
                 color: Colors.white,
                 shape: BoxShape.circle,
                 border: Border.all(color: color, width: 4)
               ),
             ),
           ],
         ),
         const SizedBox(width: 12),
         Expanded(
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               Text(title, style: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 14)),
               Text(subtitle, style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
             ],
           ),
         )
       ],
     );
  }
}

class _RoutePathPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.salmonRed
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
      
    // Simplified path for demo
    final path = Path();
    path.moveTo(150, 200);
    path.quadraticBezierTo(size.width * 0.5, size.height * 0.4, size.width - 80, size.height - 350);
    
    // Draw dashed line
    final dashPath = Path();
    double dashWidth = 10.0;
    double dashSpace = 5.0;
    double distance = 0.0;
    for (ui.PathMetric pathMetric in path.computeMetrics()) {
      while (distance < pathMetric.length) {
        dashPath.addPath(
          pathMetric.extractPath(distance, distance + dashWidth),
          Offset.zero,
        );
        distance += dashWidth + dashSpace;
      }
    }
    
    canvas.drawPath(dashPath, paint);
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

