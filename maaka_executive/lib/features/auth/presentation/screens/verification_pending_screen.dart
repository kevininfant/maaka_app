import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import 'document_rejection_screen.dart';
import 'registration_approved_screen.dart';

class VerificationPendingScreen extends StatelessWidget {
  const VerificationPendingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC), // background-light
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   const SizedBox(width: 40), // Spacer
                   Text("Status", style: GoogleFonts.publicSans(fontSize: 18, fontWeight: FontWeight.bold, color: const Color(0xFF111518))),
                   IconButton(onPressed: (){}, icon: const Icon(Icons.help_outline, color: Color(0xFF111518))),
                ],
              ),
            ),
            
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Graphic
                    Stack(
                      alignment: Alignment.center,
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 128, height: 128,
                          decoration: BoxDecoration(
                            color: AppColors.salmonRed.withOpacity(0.1),
                            shape: BoxShape.circle
                          ),
                          child: Icon(Icons.fact_check, size: 64, color: AppColors.salmonRed),
                        ),
                        Positioned(
                          right: -8, bottom: -8,
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)]),
                            child: const Icon(Icons.hourglass_top, color: Colors.orange, size: 32),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(height: 32),
                    
                    Text("We're reviewing your profile", textAlign: TextAlign.center, style: GoogleFonts.publicSans(fontSize: 28, fontWeight: FontWeight.bold, color: const Color(0xFF111518), height: 1.2)),
                    const SizedBox(height: 16),
                    Text("Your documents have been received. We are currently verifying your license and insurance details to ensure safety.", textAlign: TextAlign.center, style: GoogleFonts.publicSans(fontSize: 16, color: Colors.grey.shade600, height: 1.5)),
                    
                    const SizedBox(height: 32),
                    
                    // Chip
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: Colors.grey.shade200),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4)],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.schedule, size: 20, color: AppColors.salmonRed),
                          const SizedBox(width: 8),
                          Text("Est. time: 24 - 48 hours", style: GoogleFonts.publicSans(fontSize: 14, fontWeight: FontWeight.w500, color: const Color(0xFF111518))),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Note
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.salmonRed.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.notifications_active, color: AppColors.salmonRed, size: 24),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Sit tight!", style: GoogleFonts.publicSans(fontSize: 14, fontWeight: FontWeight.bold, color: const Color(0xFF111518))),
                                const SizedBox(height: 4),
                                Text("You don't need to keep the app open. We will send you a push notification as soon as you are approved.", style: GoogleFonts.publicSans(fontSize: 14, color: Colors.grey.shade600, height: 1.4)),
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
            
            // Bottom Actions
            Container(
              padding: const EdgeInsets.all(16),
              color: const Color(0xFFF8FAFC),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                     child: ElevatedButton(
                       onPressed: () {
                         // DEMO: Go to Approved
                         Navigator.push(context, MaterialPageRoute(builder: (_) => const RegistrationApprovedScreen()));
                       },
                       style: ElevatedButton.styleFrom(
                         backgroundColor: AppColors.salmonRed,
                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                         elevation: 2,
                       ),
                       child: Text("Simulate Approved", style: GoogleFonts.publicSans(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                     ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                     child: OutlinedButton(
                       onPressed: () {
                         // DEMO: Go to Rejected
                         Navigator.push(context, MaterialPageRoute(builder: (_) => const DocumentRejectionScreen()));
                       },
                       style: OutlinedButton.styleFrom(
                         side: BorderSide(color: AppColors.salmonRed),
                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                       ),
                       child: Text("Simulate Rejected", style: GoogleFonts.publicSans(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.salmonRed)),
                     ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                     child: TextButton(
                       onPressed: () {},
                       style: TextButton.styleFrom(
                         foregroundColor: Colors.grey.shade600,
                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                       ),
                       child: Text("Contact Support", style: GoogleFonts.publicSans(fontSize: 16, fontWeight: FontWeight.w500)),
                     ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
