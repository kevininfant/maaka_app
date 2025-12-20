import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../bloc/auth_bloc.dart';
import 'otp_verification_screen.dart';

class MobileEntryScreen extends StatefulWidget {
  const MobileEntryScreen({super.key});

  @override
  State<MobileEntryScreen> createState() => _MobileEntryScreenState();
}

class _MobileEntryScreenState extends State<MobileEntryScreen> {
  final TextEditingController _mobileController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;
  bool _mobileError = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
        if (_isFocused) _mobileError = false;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is OtpSentSuccess) {
           Navigator.push(context, MaterialPageRoute(builder: (_) => OtpVerificationScreen(mobileNumber: _mobileController.text)));
        } else if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.backgroundLight,
          body: Stack(
            children: [
              // Background Blobs
              Positioned(
                top: -size.height * 0.12,
                right: -size.width * 0.12,
                child: ImageFiltered(
                  imageFilter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
                  child: Container(
                    width: size.width * 0.5,
                    height: size.width * 0.5,
                    decoration: BoxDecoration(
                      color: AppColors.primaryGreen.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: -size.height * 0.05,
                left: -size.width * 0.1,
                child: ImageFiltered(
                  imageFilter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
                  child: Container(
                    width: size.width * 0.5,
                    height: size.width * 0.5,
                    decoration: BoxDecoration(
                      color: AppColors.primaryGreen.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),

              // Content
              CustomScrollView(
                slivers: [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                children: [
                                  SizedBox(height: size.height * 0.1),
                                  // Header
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
                                    child: const Center(
                                      child: Icon(Icons.local_mall, size: 48, color: AppColors.primaryGreen),
                                    ),
                                  ),
                                  SizedBox(height: size.height * 0.04),
                                  Text(
                                    "Enter your mobile number",
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.workSans(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textMain,
                                      letterSpacing: -0.5,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    "We will send you a confirmation code to verify your identity.",
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.workSans(
                                      fontSize: 16,
                                      color: AppColors.textSub,
                                      height: 1.5,
                                    ),
                                  ),
                                  
                                  SizedBox(height: size.height * 0.06),
                                  
                                  // Mobile Input
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
                                      child: Text(
                                        "Mobile Number",
                                        style: GoogleFonts.workSans(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.grey.shade700,
                                        ),
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      _focusNode.requestFocus();
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: _mobileError 
                                            ? AppColors.primaryRed 
                                            : (_isFocused ? AppColors.cursorhint : Colors.grey.shade300), 
                                          width: _isFocused || _mobileError ? 2 : 1
                                        ),
                                        color: AppColors.surfaceLight,
                                        borderRadius: BorderRadius.circular(16),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.02),
                                            blurRadius: 2,
                                          )
                                        ]
                                      ),
                                      child: Row(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                            child: Text(
                                              "+91", 
                                              style: GoogleFonts.workSans(
                                                fontSize: 18, 
                                                color: _mobileError ? AppColors.primaryRed : (_isFocused ? AppColors.cursorhint : AppColors.textSub), 
                                                fontWeight: FontWeight.w500
                                              )
                                            ),
                                          ),
                                          Container(
                                            width: 1, 
                                            height: 24, 
                                            color: _mobileError ? AppColors.primaryRed : (_isFocused ? AppColors.cursorhint : AppColors.borderLight)
                                          ),
                                          Expanded(
                                            child: TextField(
                                              controller: _mobileController,
                                              focusNode: _focusNode,
                                              keyboardType: TextInputType.phone,
                                              maxLength: 10,
                                              cursorColor: AppColors.cursorhint,
                                              style: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.w500, color: AppColors.textMain),
                                              decoration: InputDecoration(
                                                counterText: "",
                                                border: InputBorder.none,
                                                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                                                hintText: "00000 00000",
                                                hintStyle: TextStyle(color: Colors.grey.shade300),
                                              ),
                                              onChanged: (val) {
                                                if (_mobileError) setState(() => _mobileError = false);
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  
                                  const SizedBox(height: 24),
                                  
                                  // Button
                                  SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton(
                                      onPressed: state is AuthLoading ? null : () {
                                        if (_mobileController.text.length != 10) {
                                          setState(() => _mobileError = true);
                                          _focusNode.requestFocus();
                                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Mobile number must be 10 digits")));
                                          return;
                                        }
                                        context.read<AuthBloc>().add(SendOtpEvent(_mobileController.text));
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.primaryGreen,
                                        padding: const EdgeInsets.symmetric(vertical: 16),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        elevation: 4,
                                        shadowColor: AppColors.primaryGreen.withOpacity(0.4),
                                      ),
                                      child: state is AuthLoading 
                                           ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                                           : Text(
                                              "Get OTP",
                                              style: GoogleFonts.workSans(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.white,
                                              ),
                                            ),
                                    ),
                                  ),
                                ],
                              ),
                              
                              // Footer
                              Padding(
                                padding: const EdgeInsets.only(bottom: 32.0, top: 24.0),
                                child: RichText(
                                  textAlign: TextAlign.center,
                                  text: TextSpan(
                                    style: GoogleFonts.workSans(fontSize: 12, color: AppColors.textSub, height: 1.5),
                                    children: [
                                      const TextSpan(text: 'By clicking "Get OTP", you agree to our \n'),
                                      TextSpan(
                                        text: 'Terms of Service',
                                        style: GoogleFonts.workSans(color:  Colors.black87, fontWeight: FontWeight.w500, decoration: TextDecoration.underline),
                                      ),
                                      const TextSpan(text: ' and '),
                                      TextSpan(
                                        text: 'Privacy Policy',
                                        style: GoogleFonts.workSans(color: Colors.black87, fontWeight: FontWeight.w500, decoration: TextDecoration.underline),
                                      ),
                                      const TextSpan(text: '.'),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
            ],
          ),
        );
      },
    );
  }
}
