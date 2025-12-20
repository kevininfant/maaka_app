import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';

class LiveTrackingScreen extends StatefulWidget {
  const LiveTrackingScreen({super.key});

  @override
  State<LiveTrackingScreen> createState() => _LiveTrackingScreenState();
}

class _LiveTrackingScreenState extends State<LiveTrackingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Map Background
          Positioned.fill(
            child: Container(
              color: Colors.grey.shade200,
              child: Image.network(
                "https://lh3.googleusercontent.com/aida-public/AB6AXuC07n2bXfLSLk6ntsynpph8fPNqq6QCmRXYej_LgiyXKkrwXVzfYvW0Jc8h6urqImifAW2RUzJ9eenSonlX2SBgEtzrBSVOjTZdkUMYltZ1xYCF0EIA13_6_QssWVbjjlW-vYFZ1qXlQJlJ7YhxVnEnBH6XHuPGqjoRpm65-A5UeydLMFO_HazKEcf1mxoHlyGqEBNAA3xMm8-dWi_Api1DKLGItrU_HZgEwBNRxe6eZcBtGfATqopGLWEMwvFmr8O98QD7qi6SuBI",
                fit: BoxFit.cover,
              ),
            ),
          ),
          
          // Header Overlay
          Positioned(
            top: 50, left: 16, right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildCircleButton(Icons.arrow_back, onTap: () => Navigator.pop(context)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), borderRadius: BorderRadius.circular(24), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4)]),
                  child: Text("Order #29384", style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
                ),
                _buildCircleButton(Icons.more_horiz),
              ],
            ),
          ),
          
          // Map Marker Overlay (Center)
           Positioned(
            top: MediaQuery.of(context).size.height * 0.35, left: 0, right: 0,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30), border: Border.all(color: AppColors.primaryGreen, width: 2), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 8)]),
                  child: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: AppColors.primaryGreen.withOpacity(0.2), shape: BoxShape.circle), child: const Icon(Icons.local_shipping, color: AppColors.primaryGreen, size: 24)),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4)]),
                  child: Text("5 min away", style: GoogleFonts.workSans(fontSize: 12, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),

          // Bottom Sheet
          Positioned(
            left: 0, right: 0, bottom: 0,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.55,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(0, -5))],
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(child: Container(width: 48, height: 6, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(3)))),
                    const SizedBox(height: 24),
                    Text("Arriving in 12 min", style: GoogleFonts.workSans(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black87)),
                    Text("Latest update: 2 mins ago", style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey)),
                    const SizedBox(height: 20),
                    
                    // Simple Progress Bar
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(value: 0.75, backgroundColor: Colors.grey.shade200, valueColor: const AlwaysStoppedAnimation(AppColors.primaryGreen), minHeight: 6),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Confirmed", style: GoogleFonts.workSans(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey.shade400)),
                          Text("On the way", style: GoogleFonts.workSans(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primaryGreen)),
                          Text("Delivered", style: GoogleFonts.workSans(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey.shade400)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    // Driver Info
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: AppColors.backgroundLight, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade100)),
                      child: Row(
                        children: [
                          Container(width: 48, height: 48, decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), image: const DecorationImage(image: NetworkImage("https://lh3.googleusercontent.com/aida-public/AB6AXuBNv8dvFBStALuD6buHVFLyfDQrefCx76QJKHgR2zD_Kp2UBZV5I2PW5L0s8W0lxk2f4T8Nk6PiP6Mx9wE3pdJ2qTuvrs3O5VNLmGam30FKaVZh8gxGuzUw3X5yr9Bj3-DItNkSdHFSlfzVcEn4dkDUbEvCUe-sw_KJZ6tf4gQDjTlTL_WVmMIXZit89EUQXV3EtGVKXxGH1iDUBYM7ZMKTrWa31YxC5QmOrs5QLTbvqJZcNvoCSJgq6L6Ix4aaCOHUROYQSVv5gOk"), fit: BoxFit.cover))),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("David Michael", style: GoogleFonts.workSans(fontWeight: FontWeight.bold, fontSize: 16)),
                                Text("Toyota Prius • H382 KS", style: GoogleFonts.workSans(fontSize: 12, color: Colors.grey)),
                              ],
                            ),
                          ),
                          _buildCircleButton(Icons.chat, size: 40, iconSize: 20, color: Colors.grey.shade700, bgColor: Colors.white),
                          const SizedBox(width: 8),
                          _buildCircleButton(Icons.call, size: 40, iconSize: 20, color: Colors.white, bgColor: AppColors.primaryGreen),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    Text("Delivery Status", style: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    
                    // Timeline
                    _buildTimelineItem("Review Quotation", "Quotation received from executive.", true, true),
                    _buildTimelineItem("Approve Quotation", "You approved the order amount.", true, true),
                    _buildTimelineItem("Store Processing", "Items are being packed with care.", true, true),
                    _buildTimelineItem("Out for Delivery", "David is on the way to you.", true, true, isLast: false, isActive: true),
                    _buildTimelineItem("Delivered", "Estimated 12:45 PM", false, false, isLast: true),

                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCircleButton(IconData icon, {double size = 40, double iconSize = 24, Color? color, Color? bgColor, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size, height: size,
        decoration: BoxDecoration(color: bgColor ?? Colors.white.withOpacity(0.9), shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4)]),
        child: Icon(icon, size: iconSize, color: color ?? Colors.black87),
      ),
    );
  }

  Widget _buildTimelineItem(String title, String subtitle, bool isCompleted, bool showLine, {bool isLast = false, bool isActive = false}) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 32, height: 32,
                decoration: BoxDecoration(
                  color: isCompleted ? AppColors.primaryGreen.withOpacity(0.2) : (isActive ? AppColors.primaryGreen : Colors.grey.shade100),
                  shape: BoxShape.circle,
                  border: isCompleted || isActive ? null : Border.all(color: Colors.grey.shade300),
                ),
                child: Icon(
                  isActive ? Icons.local_shipping : (isCompleted ? Icons.check : Icons.location_on),
                  size: 18,
                  color: isActive ? Colors.white : (isCompleted ? AppColors.primaryGreen : Colors.grey.shade400),
                ),
              ),
              if (!isLast) Expanded(child: Container(width: 2, color: isCompleted ? AppColors.primaryGreen : Colors.grey.shade200)),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Text(title, style: GoogleFonts.workSans(fontWeight: FontWeight.bold, fontSize: 14, color: isCompleted || isActive ? Colors.black87 : Colors.grey)),
                   Text(subtitle, style: GoogleFonts.workSans(fontSize: 12, color: isActive ? AppColors.primaryGreen : Colors.grey)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
