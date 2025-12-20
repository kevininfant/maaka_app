import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../shop/presentation/screens/dashboard_screen.dart';

class PaymentSuccessfulScreen extends StatefulWidget {
  const PaymentSuccessfulScreen({super.key});

  @override
  State<PaymentSuccessfulScreen> createState() => _PaymentSuccessfulScreenState();
}

class _PaymentSuccessfulScreenState extends State<PaymentSuccessfulScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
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
          // Background Gradient
          Positioned(
            top: 0, left: 0, right: 0, height: 400,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter, end: Alignment.bottomCenter,
                  colors: [AppColors.primaryGreen.withOpacity(0.1), Colors.transparent],
                ),
              ),
            ),
          ),
          
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 60),
                        // Success Icon
                        ScaleTransition(
                          scale: _scaleAnimation,
                          child: Container(
                            width: 144, height: 144,
                            decoration: BoxDecoration(
                              color: AppColors.primaryGreen.withOpacity(0.1),
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.primaryGreen.withOpacity(0.2)),
                            ),
                            child: Center(
                              child: Container(
                                width: 96, height: 96,
                                decoration: const BoxDecoration(color: AppColors.primaryGreen, shape: BoxShape.circle, boxShadow: [BoxShadow(color: AppColors.primaryGreen, blurRadius: 20, spreadRadius: -10)]),
                                child: const Icon(Icons.check_circle, color: Colors.white, size: 48),
                              ),
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 40),
                        Text("Payment Recorded!", style: GoogleFonts.workSans(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.black87)),
                        const SizedBox(height: 8),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 32),
                           child: Text("The cash payment has been successfully verified and added to your wallet.", textAlign: TextAlign.center, style: GoogleFonts.workSans(fontSize: 14, color: Colors.grey.shade600, height: 1.5)),
                         ),
                        
                        const SizedBox(height: 40),
                        
                        // Detail Card
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 40, offset: const Offset(0, 12))],
                          ),
                          child: Container(
                            padding: const EdgeInsets.all(32),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.grey.shade100),
                            ),
                            child: Column(
                              children: [
                                Text("TOTAL COLLECTED", style: GoogleFonts.workSans(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey.shade400, letterSpacing: 1.5)),
                                const SizedBox(height: 4),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("₹", style: GoogleFonts.workSans(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87, height: 1.5)),
                                    const SizedBox(width: 4),
                                    Text("387", style: GoogleFonts.workSans(fontSize: 56, fontWeight: FontWeight.bold, color: Colors.black87, height: 1)),
                                  ],
                                ),
                                const SizedBox(height: 32),
                                _buildDetailRow(Icons.receipt_long, "Order ID", "#29384"),
                                _buildDivider(),
                                _buildDetailRow(Icons.person, "Customer", "David Michael"),
                                _buildDivider(),
                                _buildDetailRow(Icons.schedule, "Time", "12:45 PM"),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
                
                // Bottom Buttons
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, -4))],
                  ),
                  child: Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: () {}, // "View Next Task" logic placeholder
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryGreen,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            elevation: 4,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("View Next Task", style: GoogleFonts.workSans(fontWeight: FontWeight.bold, fontSize: 18)),
                              const SizedBox(width: 8),
                              const Icon(Icons.arrow_forward),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextButton(
                        onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const DashboardScreen()), (route) => false),
                        child: Text("Return to Dashboard", style: GoogleFonts.workSans(fontWeight: FontWeight.bold, color: Colors.grey.shade500)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
               Container(
                 width: 32, height: 32,
                 decoration: BoxDecoration(color: Colors.grey.shade50, shape: BoxShape.circle),
                 child: Icon(icon, size: 16, color: Colors.grey.shade500),
               ),
               const SizedBox(width: 12),
               Text(label, style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey.shade500)),
            ],
          ),
          Text(value, style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
        ],
      ),
    );
  }

  Widget _buildDivider() => Divider(height: 1, color: Colors.grey.shade200); // Dashed border not natively simple, using solid for now
}
