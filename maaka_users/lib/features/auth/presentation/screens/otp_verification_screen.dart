import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../bloc/auth_bloc.dart';
import 'create_mpin_screen.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String mobileNumber;
  const OtpVerificationScreen({super.key, required this.mobileNumber});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final List<TextEditingController> _controllers = List.generate(4, (_) => TextEditingController());
  
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthVerifiedSuccess) {
           Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateMpinScreen()));
        } else if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.backgroundLight,
          body: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                SizedBox(height: size.height * 0.08),
                Container(
                  width: 80,
                  height: 80,
                   decoration: BoxDecoration(
                                      color: AppColors.surfaceLight,
                                      borderRadius: BorderRadius.circular(24),
                                      border: Border.all(color: Colors.white.withOpacity(0.5)),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.05),
                                          blurRadius: 10,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                  child: const Center(child: Icon(Icons.sms, color: AppColors.primaryGreen, size: 40)),
                ),
                SizedBox(height: size.height * 0.03),
                Text(
                  "Verify Phone Number",
                  style: GoogleFonts.workSans(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textMain),
                ),
                const SizedBox(height: 12),
                Text(
                  "We have sent a 4-digit code to your mobile number +91 ${widget.mobileNumber}",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.workSans(color: AppColors.textSub),
                ),
                SizedBox(height: size.height * 0.04),
                
                // OTP Inputs
                 Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(4, (index) {
                    return SizedBox(
                      width: 60,
                      height: 60,
                      child: TextField(
                        controller: _controllers[index],
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        maxLength: 1,
                        style: GoogleFonts.workSans(fontSize: 24, fontWeight: FontWeight.bold),
                        cursorColor: AppColors.cursorhint,
                        decoration: InputDecoration(
                          counterText: "",
                          filled: true,
                          fillColor: AppColors.surfaceLight,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Colors.grey)),
                          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
                          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.cursorhint, width: 2)),
                        ),
                        onChanged: (val) {
                          if (val.isNotEmpty && index < 3) {
                            FocusScope.of(context).nextFocus();
                          }
                        },
                      ),
                    );
                  }),
                ),

                SizedBox(height: size.height * 0.04),
                
                Column(
                  children: [
                    Text(
                      "Didn't receive code?",
                      style: GoogleFonts.workSans(
                        fontSize: 14,
                        color: Colors.blueGrey, // closest to slate-500
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () {
                        // TODO: Implement Resend OTP logic
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("OTP Resent!")));
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.primaryGreen, // text-primary
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.refresh, size: 18),
                          const SizedBox(width: 4),
                          Text(
                            "Resend OTP",
                            style: GoogleFonts.workSans(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),
                
                 SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: state is AuthLoading ? null : () {
                           String otp = _controllers.map((e) => e.text).join();
                           if (otp.length == 4) {
                             context.read<AuthBloc>().add(VerifyOtpEvent(widget.mobileNumber, otp));
                           }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryGreen,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 4,
                          shadowColor: AppColors.primaryGreen.withOpacity(0.4),
                        ),
                        child: state is AuthLoading 
                             ? const CircularProgressIndicator(color: Colors.white)
                             : Text(
                                "Verify & Proceed",
                                style: GoogleFonts.workSans(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
              ],
            ),
          ),
        );
      },
    );
  }
}
