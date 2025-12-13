import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_state.dart';
import 'register_screen.dart';
import 'otp_verification_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _mobileController = TextEditingController();

  @override
  void dispose() {
    _mobileController.dispose();
    super.dispose();
  }

  void _onGetOtp() {
    if (_mobileController.text.length < 10) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please enter a valid mobile number")));
      return;
    }
    // Proceed to OTP Screen
    Navigator.push(context, MaterialPageRoute(builder: (_) => OtpVerificationScreen(mobileNumber: _mobileController.text.isEmpty ? "+91 98*** **321" : _mobileController.text)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7), // background-light
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        const SizedBox(height: 48),
                        
                        // Logo/Badge
                        Container(
                          width: 96, height: 96,
                          decoration: BoxDecoration(
                            color: AppColors.salmonRed.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: AppColors.salmonRed.withOpacity(0.2)),
                            boxShadow: [BoxShadow(color: AppColors.salmonRed.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10))]
                          ),
                          child: Icon(Icons.badge_outlined, size: 48, color: AppColors.salmonRed),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Partner App Tag
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.salmonRed.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: AppColors.salmonRed.withOpacity(0.2))
                          ),
                          child: Text("PARTNER APP", style: GoogleFonts.workSans(color: AppColors.salmonRed, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Title
                        Text("Maaka Executive", style: GoogleFonts.workSans(fontSize: 32, fontWeight: FontWeight.bold, color: const Color(0xFF0F172A), letterSpacing: -0.5)),
                        const SizedBox(height: 12),
                        Text(
                          "Login or register with your mobile number to access your dashboard.",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.workSans(fontSize: 15, color: Colors.grey.shade500, height: 1.5),
                        ),
                        
                        const SizedBox(height: 48),
                        
                        // Form
                        Align(alignment: Alignment.centerLeft, child: Text("Mobile Number", style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.grey.shade700))),
                        const SizedBox(height: 8),
                        
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.grey.shade200),
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))]
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                height: 60,
                                decoration: BoxDecoration(
                                   border: Border(right: BorderSide(color: Colors.grey.shade200))
                                ),
                                alignment: Alignment.center,
                                child: Row(
                                  children: [
                                    Icon(Icons.smartphone, color: Colors.grey.shade400, size: 20),
                                    const SizedBox(width: 8),
                                    Text("+91", style: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.grey.shade700)),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: TextField(
                                  controller: _mobileController,
                                  keyboardType: TextInputType.phone,
                                  style: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.w600, letterSpacing: 0.5),
                                  decoration: InputDecoration(
                                    hintText: "00000 00000",
                                    hintStyle: GoogleFonts.workSans(color: Colors.grey.shade300),
                                    border: InputBorder.none,
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Info Box
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.grey.shade100)
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.sms_outlined, color: AppColors.salmonRed, size: 24),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  "We will send a 6-digit One Time Password (OTP) to verify your number.",
                                  style: GoogleFonts.workSans(fontSize: 13, color: Colors.grey.shade500, height: 1.4),
                                ),
                              )
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Login Button (Get OTP)
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _onGetOtp,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.salmonRed,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              elevation: 10,
                              shadowColor: AppColors.salmonRed.withOpacity(0.3),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("Get OTP", style: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.bold)),
                                const SizedBox(width: 8),
                                const Icon(Icons.arrow_forward, size: 20)
                              ],
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // Register Button (New Addition as requested)
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            onPressed: () {
                              Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen()));
                            },
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.salmonRed,
                              side: BorderSide(color: AppColors.salmonRed.withOpacity(0.3), width: 1.5),
                              padding: const EdgeInsets.symmetric(vertical: 18),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), 
                              backgroundColor: Colors.white,
                            ),
                            child: Text("Register New Account", style: GoogleFonts.workSans(fontSize: 15, fontWeight: FontWeight.bold)),
                          ),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        TextButton.icon(
                          onPressed: () {},
                          icon: Icon(Icons.help_outline, size: 18, color: Colors.grey.shade500),
                          label: Text("Trouble logging in?", style: GoogleFonts.workSans(color: Colors.grey.shade500, fontWeight: FontWeight.w500)),
                        ),
                      ],
                    ),
                    
                    // Footer
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: Column(
                        children: [
                           Text("By proceeding, you agree to Maaka's", style: GoogleFonts.workSans(fontSize: 11, color: Colors.grey.shade400)),
                           const SizedBox(height: 4),
                           Row(
                             mainAxisAlignment: MainAxisAlignment.center,
                             children: [
                               Text("Terms of Service", style: GoogleFonts.workSans(fontSize: 11, color: AppColors.salmonRed, fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
                               Text(" & ", style: GoogleFonts.workSans(fontSize: 11, color: Colors.grey.shade400)),
                               Text("Privacy Policy", style: GoogleFonts.workSans(fontSize: 11, color: AppColors.salmonRed, fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
                             ],
                           )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
