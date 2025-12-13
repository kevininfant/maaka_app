import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import 'create_mpin_screen.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String mobileNumber;
  const OtpVerificationScreen({super.key, required this.mobileNumber});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  // 4 digit OTP
  final List<TextEditingController> _controllers = List.generate(4, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (index) => FocusNode());

  @override
  void dispose() {
    for (var c in _controllers) {
      c.dispose();
    }
    for (var f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _onVerify() {
    // Collect OTP
    String otp = _controllers.map((e) => e.text).join();
    if (otp.length == 4) {
      // Navigate to MPIN creation (Step 3)
      Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateMpinScreen()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please enter complete OTP")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Container(
           constraints: BoxConstraints(minHeight: MediaQuery.of(context).size.height),
           padding: const EdgeInsets.symmetric(horizontal: 24),
           child: Column(
             children: [
               const SizedBox(height: 60),
               // Header
               Container(
                 padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                 decoration: BoxDecoration(
                   color: Colors.white,
                   border: Border.all(color: Colors.grey.shade200),
                   borderRadius: BorderRadius.circular(20)
                 ),
                 child: Text("EXECUTIVE PORTAL", style: GoogleFonts.workSans(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
               ),
               const SizedBox(height: 24),
               Container(
                 width: 80, height: 80,
                 decoration: BoxDecoration(
                   color: AppColors.salmonRed.withOpacity(0.1),
                   borderRadius: BorderRadius.circular(20),
                   border: Border.all(color: AppColors.salmonRed.withOpacity(0.2), width: 2)
                 ),
                 child: Icon(Icons.badge_outlined, size: 40, color: AppColors.salmonRed),
               ),
               const SizedBox(height: 24),
               Text("OTP Verification", style: GoogleFonts.workSans(fontSize: 28, fontWeight: FontWeight.bold, color: const Color(0xFF0F172A))),
               const SizedBox(height: 12),
               Text.rich(
                 TextSpan(
                   text: "We have sent a verification code to your registered number ",
                   style: GoogleFonts.workSans(fontSize: 14, color: Colors.grey.shade500),
                   children: [
                     TextSpan(text: widget.mobileNumber, style: GoogleFonts.workSans(color: Colors.black, fontWeight: FontWeight.w600))
                   ]
                 ),
                 textAlign: TextAlign.center,
               ),
               
               const SizedBox(height: 48),
               
               // OTP Fields
               Text("Enter 4-digit OTP", style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey.shade500)),
               const SizedBox(height: 16),
               Row(
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: List.generate(4, (index) {
                   return Container(
                     margin: const EdgeInsets.symmetric(horizontal: 8),
                     width: 64, height: 64,
                     child: TextField(
                       controller: _controllers[index],
                       focusNode: _focusNodes[index],
                       textAlign: TextAlign.center,
                       keyboardType: TextInputType.number,
                       maxLength: 1,
                       style: GoogleFonts.workSans(fontSize: 24, fontWeight: FontWeight.bold),
                       decoration: InputDecoration(
                         counterText: "",
                         contentPadding: EdgeInsets.zero,
                         border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                         enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Colors.grey.shade200, width: 2)),
                         focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: AppColors.salmonRed, width: 2)),
                         filled: true,
                         fillColor: Colors.white,
                       ),
                       onChanged: (val) {
                         if (val.isNotEmpty && index < 3) {
                           _focusNodes[index + 1].requestFocus();
                         }
                         if (val.isEmpty && index > 0) {
                           _focusNodes[index - 1].requestFocus();
                         }
                       },
                     ),
                   );
                 }),
               ),
               
               const SizedBox(height: 40),
               
               // Resend
               Text("Didn't receive the code?", style: GoogleFonts.workSans(color: Colors.grey.shade500, fontSize: 13)),
               const SizedBox(height: 8),
               Row(
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                   TextButton(
                     onPressed: () {},
                     child: Text("Resend OTP", style: GoogleFonts.workSans(color: AppColors.salmonRed, fontWeight: FontWeight.bold)),
                   ),
                   const SizedBox(width: 8),
                   Text("|", style: GoogleFonts.workSans(color: Colors.grey.shade300)),
                   const SizedBox(width: 8),
                   Text("00:45", style: GoogleFonts.workSans(color: Colors.grey.shade400, fontWeight: FontWeight.w500))
                 ],
               ),
               
               const SizedBox(height: 24),
               
               // Button
               SizedBox(
                 width: double.infinity,
                 child: ElevatedButton(
                   onPressed: _onVerify,
                   style: ElevatedButton.styleFrom(
                     backgroundColor: AppColors.salmonRed,
                     foregroundColor: Colors.white,
                     padding: const EdgeInsets.symmetric(vertical: 20),
                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                     elevation: 8,
                     shadowColor: AppColors.salmonRed.withOpacity(0.3),
                   ),
                   child: Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       Text("Verify & Proceed", style: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.bold)),
                       const SizedBox(width: 8),
                       const Icon(Icons.arrow_forward_rounded, size: 20)
                     ],
                   ),
                 ),
               ),
               
               const SizedBox(height: 16),
               
               TextButton.icon(
                 onPressed: () => Navigator.pop(context),
                 icon: const Icon(Icons.phonelink_ring, size: 20, color: Colors.grey),
                 label: Text("Change Mobile Number", style: GoogleFonts.workSans(color: Colors.grey.shade600, fontWeight: FontWeight.w500)),
               )
             ],
           ),
        ),
      ),
    );
  }
}
