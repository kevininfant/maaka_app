import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import 'verification_pending_screen.dart';

class RegisterStep3Screen extends StatefulWidget {
  final String name;
  final String email;
  final String mobile;
  final String password;
  final String vehicleType;
  final String address;
  final String city;
  final String state;
  final String zip;

  const RegisterStep3Screen({
    super.key,
    required this.name,
    required this.email,
    required this.mobile,
    required this.password,
    required this.vehicleType,
    required this.address,
    required this.city,
    required this.state,
    required this.zip,
  });

  @override
  State<RegisterStep3Screen> createState() => _RegisterStep3ScreenState();
}

class _RegisterStep3ScreenState extends State<RegisterStep3Screen> {
  // Simulating file selection state
  bool _idUploaded = false;
  bool _licenseUploaded = false;
  bool _registrationUploaded = false;

  void _onCompleteRegistration() {
    // In a real app, we would upload files first, get URLs, then register.
    // Here we just proceed to register with mock data.
    
    // Check if critical docs are "uploaded" (simulated by checking if user clicked them? 
    // Or just allow proceed for demo. Let's allow proceed but maybe show a snackbar if emptiness is critical.
    // For smoothness, I'll just proceed.)

    context.read<AuthBloc>().add(
      RegisterRequested(
        name: widget.name,
        email: widget.email,
        mobile: widget.mobile,
        password: widget.password,
        vehicleType: widget.vehicleType,
        address: widget.address,
        city: widget.city,
        state: widget.state,
        zip: widget.zip,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // background-light
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            Navigator.pushAndRemoveUntil(
              context, 
              MaterialPageRoute(builder: (_) => const VerificationPendingScreen()), 
              (route) => false
            );
          } else if (state is AuthFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      Container(
                        width: 48, height: 48,
                        decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.transparent),
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF111318), size: 20),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          "Verification",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.publicSans(fontSize: 18, fontWeight: FontWeight.bold, color: const Color(0xFF111318)),
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),

                // Progress Indicators
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(child: Container(height: 6, decoration: BoxDecoration(color: AppColors.salmonRed.withOpacity(0.3), borderRadius: BorderRadius.circular(100)))),
                          const SizedBox(width: 6),
                          Expanded(child: Container(height: 6, decoration: BoxDecoration(color: AppColors.salmonRed.withOpacity(0.3), borderRadius: BorderRadius.circular(100)))),
                          const SizedBox(width: 6),
                          Expanded(child: Container(height: 6, decoration: BoxDecoration(color: AppColors.salmonRed.withOpacity(0.3), borderRadius: BorderRadius.circular(100)))),
                          const SizedBox(width: 6),
                          Expanded(child: Container(height: 6, decoration: BoxDecoration(color: AppColors.salmonRed, borderRadius: BorderRadius.circular(100)))),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text("Step 4 of 4", style: GoogleFonts.publicSans(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey.shade500)), 
                      // Note: HTML says Step 4 of 4, but contextually it's Step 3 screen. Assuming HTML is logic.
                    ],
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Almost there! Upload your documents", style: GoogleFonts.publicSans(fontSize: 24, fontWeight: FontWeight.bold, color: const Color(0xFF111318), height: 1.2)),
                        const SizedBox(height: 8),
                        Text("Please upload clear photos of the originals to speed up verification.", style: GoogleFonts.publicSans(fontSize: 16, color: Colors.grey.shade600)),
                        const SizedBox(height: 32),

                        // Goverment ID
                        Text("Government ID Proof", style: GoogleFonts.publicSans(fontSize: 18, fontWeight: FontWeight.bold, color: const Color(0xFF111318))),
                        const SizedBox(height: 12),
                        _buildUploadCard(
                          label: "Upload Front Side",
                          subLabel: "JPEG, PNG or PDF (Max 5MB)",
                          icon: Icons.add_a_photo,
                          isUploaded: _idUploaded,
                          onTap: () => setState(() => _idUploaded = !_idUploaded),
                          fileName: "id_front_scan.jpg"
                        ),
                        if (_idUploaded) ...[
                           const SizedBox(height: 16),
                           // Can add back side here if needed, keeping simple for now
                        ],

                        const SizedBox(height: 24),

                        // Driver's License
                        Text("Driver's License", style: GoogleFonts.publicSans(fontSize: 18, fontWeight: FontWeight.bold, color: const Color(0xFF111318))),
                        const SizedBox(height: 12),
                         _buildUploadCard(
                          label: "Upload License Document",
                          subLabel: "Make sure expiration date is visible",
                          icon: Icons.description,
                          isUploaded: _licenseUploaded,
                          onTap: () => setState(() => _licenseUploaded = !_licenseUploaded),
                          fileName: "license_scan.jpg"
                        ),

                        const SizedBox(height: 24),

                        // Vehicle Registration
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Vehicle Registration", style: GoogleFonts.publicSans(fontSize: 18, fontWeight: FontWeight.bold, color: const Color(0xFF111318))),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(100)),
                              child: Text("OPTIONAL", style: GoogleFonts.publicSans(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey.shade600)),
                            )
                          ],
                        ),
                        const SizedBox(height: 12),
                         _buildUploadCard(
                          label: "Upload Registration",
                          subLabel: "",
                          icon: Icons.upload_file,
                          isCompact: true,
                          isUploaded: _registrationUploaded,
                          onTap: () => setState(() => _registrationUploaded = !_registrationUploaded),
                          fileName: "registration_doc.pdf"
                        ),
                        
                        const SizedBox(height: 24),
                        Center(
                          child: TextButton.icon(
                            onPressed: (){},
                            icon: Icon(Icons.help_outline, size: 18, color: AppColors.salmonRed),
                            label: Text("Having trouble uploading?", style: GoogleFonts.publicSans(fontWeight: FontWeight.w500, color: AppColors.salmonRed)),
                          ),
                        ),
                        const SizedBox(height: 80), // Space for bottom button
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey.shade100)),
        ),
        child: SafeArea( // Ensure button is above home indicator
          child: SizedBox(
             width: double.infinity,
             height: 48,
             child: ElevatedButton(
               onPressed: _onCompleteRegistration,
               style: ElevatedButton.styleFrom(
                 backgroundColor: AppColors.salmonRed,
                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                 elevation: 4,
                 shadowColor: AppColors.salmonRed.withOpacity(0.3)
               ),
               child: BlocBuilder<AuthBloc, AuthState>(
                 builder: (context, state) {
                   if (state is AuthLoading) return const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2));
                   return Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       Text("Complete Registration", style: GoogleFonts.publicSans(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                       const SizedBox(width: 8),
                       const Icon(Icons.check_circle, color: Colors.white, size: 20)
                     ],
                   );
                 }
               ),
             ),
          ),
        ),
      ),
    );
  }

  Widget _buildUploadCard({
    required String label,
    required String subLabel,
    required IconData icon,
    required bool isUploaded,
    required VoidCallback onTap,
    String fileName = "document.jpg",
    bool isCompact = false,
  }) {
    if (isUploaded) {
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4, offset: const Offset(0,2))],
        ),
        child: Row(
          children: [
            Container(
              width: 48, height: 48,
              decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(8)),
              child: Icon(Icons.description, color: Colors.grey.shade400), 
              // In real app, show thumbnail here
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(fileName, style: GoogleFonts.publicSans(fontSize: 14, fontWeight: FontWeight.w500, color: const Color(0xFF111318))),
                  Row(
                    children: [
                      const Icon(Icons.check_circle, size: 12, color: Colors.green),
                      const SizedBox(width: 4),
                      Text("Uploaded", style: GoogleFonts.publicSans(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.green)),
                    ],
                  )
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.grey),
              onPressed: onTap,
            )
          ],
        ),
      );
    }

    if (isCompact) {
      return GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Row(
            children: [
              Container(
                 padding: const EdgeInsets.all(8),
                 decoration: BoxDecoration(color: Colors.grey.shade100, shape: BoxShape.circle),
                 child: Icon(icon, size: 20, color: Colors.grey.shade500),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(label, style: GoogleFonts.publicSans(fontSize: 14, fontWeight: FontWeight.w500, color: const Color(0xFF111318)))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: AppColors.salmonRed.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: Text("Select", style: GoogleFonts.publicSans(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.salmonRed)),
              )
            ],
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color(0xFFF9FAFB), // gray-50
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid), // Dashed ideal
        ),
        child: Column(
          children: [
             Container(
               width: 48, height: 48,
               decoration: BoxDecoration(color: AppColors.salmonRed.withOpacity(0.1), shape: BoxShape.circle),
               child: Icon(icon, color: AppColors.salmonRed, size: 24),
             ),
             const SizedBox(height: 12),
             Text(label, style: GoogleFonts.publicSans(fontSize: 14, fontWeight: FontWeight.w500, color: const Color(0xFF111318))),
             if (subLabel.isNotEmpty) ...[
               const SizedBox(height: 4),
               Text(subLabel, style: GoogleFonts.publicSans(fontSize: 12, color: Colors.grey.shade500)),
             ]
          ],
        ),
      ),
    );
  }
}
