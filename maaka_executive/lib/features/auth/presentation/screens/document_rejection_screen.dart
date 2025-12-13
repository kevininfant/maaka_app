import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';

class DocumentRejectionScreen extends StatelessWidget {
  const DocumentRejectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // background-light
      body: SafeArea(
        child: Column(
          children: [
            // Top Navigation
            Container(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 48, height: 48,
                      color: Colors.transparent,
                      child: const Icon(Icons.arrow_back, color: Color(0xFF0F172A), size: 24),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 48), // Balance for back button
                      child: Text(
                        "Registration Issue",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.publicSans(fontSize: 18, fontWeight: FontWeight.bold, color: const Color(0xFF0F172A)),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 100),
                child: Column(
                  children: [
                    // Status Header
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                      child: Column(
                        children: [
                          // Illustration placeholder
                          Container(
                            height: 150, width: 200,
                            decoration: const BoxDecoration(
                              // Using an icon as placeholder for the BG image in HTML
                              color: Colors.transparent,
                            ),
                            child: Center(child: Icon(Icons.error_outline, size: 80, color: Colors.grey.shade300)), 
                          ),
                          const SizedBox(height: 16),
                          Text(
                            "Action Required",
                            style: GoogleFonts.publicSans(fontSize: 20, fontWeight: FontWeight.bold, color: const Color(0xFF0F172A)),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "We couldn't verify your Driver's License. Please review the issue below and upload a new photo to continue.",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.publicSans(fontSize: 14, color: const Color(0xFF64748B), height: 1.5),
                          ),
                        ],
                      ),
                    ),

                    // Rejection Details
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Correction Needed", style: GoogleFonts.publicSans(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF0F172A))),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: const Color(0xFFFEF2F2), // red-50
                              border: Border.all(color: const Color(0xFFFECACA)), // red-200
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.error, color: Color(0xFFDC2626)), // red-600
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text("Reason: Image is blurry", style: GoogleFonts.publicSans(fontSize: 14, fontWeight: FontWeight.bold, color: const Color(0xFF0F172A))),
                                          const SizedBox(height: 4),
                                          Text("The text on your ID was not readable. Please ensure good lighting and steady focus.", style: GoogleFonts.publicSans(fontSize: 14, color: const Color(0xFF475569))),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                                const SizedBox(height: 16),
                                const Divider(height: 1, color: Color(0xFFFECACA)),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Icon(Icons.info_outline, size: 20, color: AppColors.salmonRed),
                                    const SizedBox(width: 8),
                                    Text("View photo guidelines", style: GoogleFonts.publicSans(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.salmonRed)),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Document List
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          // Rejected Item
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: const Color(0xFFFECACA)), // red-200
                              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 1))],
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(color: const Color(0xFFFEE2E2), borderRadius: BorderRadius.circular(100)), // red-100
                                      child: Text("REJECTED", style: GoogleFonts.publicSans(fontSize: 10, fontWeight: FontWeight.bold, color: const Color(0xFFB91C1C))), // red-700
                                    ),
                                    Text("Oct 12, 10:30 AM", style: GoogleFonts.publicSans(fontSize: 12, color: const Color(0xFF94A3B8))),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Container(
                                      width: 96, height: 96,
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade100,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Icon(Icons.image, color: Colors.grey),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text("Driver's License (Front)", style: GoogleFonts.publicSans(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF0F172A))),
                                          const SizedBox(height: 4),
                                          Text("File: license_front.jpg", style: GoogleFonts.publicSans(fontSize: 12, color: const Color(0xFF64748B))),
                                          const SizedBox(height: 12),
                                          SizedBox(
                                            height: 36,
                                            width: double.infinity,
                                            child: ElevatedButton.icon(
                                              onPressed: () {},
                                              icon: const Icon(Icons.camera_alt, size: 18, color: Colors.white),
                                              label: Text("Retake Photo", style: GoogleFonts.publicSans(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white)),
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: AppColors.salmonRed,
                                                elevation: 0,
                                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    )
                                  ],
                                )
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Accepted Item
                          Opacity(
                            opacity: 0.6,
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: const Color(0xFFE2E8F0)), // slate-200
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(color: const Color(0xFFDCFCE7), borderRadius: BorderRadius.circular(100)), // green-100
                                        child: Row(
                                          children: [
                                            const Icon(Icons.check, size: 12, color: Color(0xFF15803D)), // green-700
                                            const SizedBox(width: 4),
                                            Text("VERIFIED", style: GoogleFonts.publicSans(fontSize: 10, fontWeight: FontWeight.bold, color: const Color(0xFF15803D))),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                       Container(
                                        width: 96, height: 96,
                                        decoration: BoxDecoration(
                                          color: Colors.grey.shade100,
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: const Icon(Icons.image, color: Colors.grey),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text("Driver's License (Back)", style: GoogleFonts.publicSans(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF0F172A))),
                                            const SizedBox(height: 4),
                                            Text("Uploaded Oct 12, 10:31 AM", style: GoogleFonts.publicSans(fontSize: 12, color: const Color(0xFF64748B))),
                                            const SizedBox(height: 12),
                                            // Edit button (Text)
                                            InkWell(
                                              onTap: (){},
                                              child: Row(
                                                children: [
                                                  Icon(Icons.edit, size: 16, color: Colors.grey.shade500),
                                                  const SizedBox(width: 4),
                                                  Text("Edit", style: GoogleFonts.publicSans(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey.shade500))
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    // Help Section
                     Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.help_outline, color: AppColors.salmonRed, size: 20),
                            const SizedBox(width: 12),
                            Expanded(child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Need help?", style: GoogleFonts.publicSans(fontSize: 14, fontWeight: FontWeight.bold, color: const Color(0xFF0F172A))),
                                const SizedBox(height: 4),
                                Text("If you can't upload the document, contact support for manual verification.", style: GoogleFonts.publicSans(fontSize: 14, color: const Color(0xFF475569))),
                                const SizedBox(height: 4),
                                Text("Contact Support", style: GoogleFonts.publicSans(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.salmonRed)),
                              ],
                            ))
                          ],
                        ),
                      ),
                     ),
                     const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey.shade100)),
        ),
        child: SafeArea(
          child: SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () {
                // Submit logic
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.salmonRed,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 4,
                 shadowColor: AppColors.salmonRed.withOpacity(0.3)
              ),
              child: Text("Submit for Review", style: GoogleFonts.publicSans(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
            ),
          ),
        ),
      ),
    );
  }
}
