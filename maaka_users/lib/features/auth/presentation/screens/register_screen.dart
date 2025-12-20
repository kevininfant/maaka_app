import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../bloc/auth_bloc.dart';

import '../../../shop/presentation/screens/dashboard_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPassController = TextEditingController();
  
  final FocusNode _nameFocusNode = FocusNode();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _mobileFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();
  final FocusNode _confirmPassFocusNode = FocusNode();

  bool _nameError = false;
  bool _emailError = false;
  bool _mobileError = false;
  bool _passwordError = false;
  bool _confirmPassError = false;

  bool _isMobileFocused = false;
  bool _isPrivacyChecked = false;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _mobileFocusNode.addListener(() {
      setState(() {
        _isMobileFocused = _mobileFocusNode.hasFocus;
        if (_isMobileFocused) _mobileError = false;
      });
    });
    _nameFocusNode.addListener(() { if (_nameFocusNode.hasFocus) setState(() => _nameError = false); });
    _emailFocusNode.addListener(() { if (_emailFocusNode.hasFocus) setState(() => _emailError = false); });
    _passwordFocusNode.addListener(() { if (_passwordFocusNode.hasFocus) setState(() => _passwordError = false); });
    _confirmPassFocusNode.addListener(() { if (_confirmPassFocusNode.hasFocus) setState(() => _confirmPassError = false); });
  }

  @override
  void dispose() {
    _nameFocusNode.dispose();
    _emailFocusNode.dispose();
    _mobileFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPassFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const DashboardScreen()), (route) => false);
        } else if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.backgroundLight,
          body: Column(
            children: [
              // Header / Nav
              Container(
                padding: const EdgeInsets.fromLTRB(16, 48, 16, 16),
                color: AppColors.backgroundLight.withOpacity(0.9),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      borderRadius: BorderRadius.circular(24),
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.transparent,
                        ),
                        child: Icon(Icons.arrow_back, color: AppColors.textMain),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        "Create Account",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.workSans(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textMain,
                        ),
                      ),
                    ),
                    const SizedBox(width: 48), // Balance spacing
                  ],
                ),
              ),
              
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Text(
                        "Welcome to Maaka",
                        style: GoogleFonts.workSans(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textMain,
                          height: 1.1,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Create your account to start ordering fresh meat and groceries delivered to your door.",
                        style: GoogleFonts.workSans(
                          fontSize: 16,
                          color: AppColors.textMain.withOpacity(0.7),
                        ),
                      ),
                      const SizedBox(height: 24),
                      
                      // Full Name
                      _buildLabel("Full Name"),
                      const SizedBox(height: 8),
                      _buildTextField(_nameController, "John Doe", false, _nameFocusNode, _nameError),
                      
                      const SizedBox(height: 16),
                      
                      // Email
                      _buildLabel("Email"),
                      const SizedBox(height: 8),
                      _buildTextField(_emailController, "john.doe@example.com", false, _emailFocusNode, _emailError, type: TextInputType.emailAddress),
                      
                      const SizedBox(height: 16),
                      
                      // Mobile
                      _buildLabel("Mobile Number"),
                      const SizedBox(height: 8),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: _mobileError 
                                ? AppColors.primaryRed 
                                : (_isMobileFocused ? AppColors.cursorhint : Colors.grey.shade300),
                            width: _isMobileFocused || _mobileError ? 2 : 1,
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
                                  color: _mobileError ? AppColors.primaryRed : (_isMobileFocused ? AppColors.cursorhint : AppColors.textSub),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Container(
                              width: 1,
                              height: 24,
                              color: _mobileError ? AppColors.primaryRed : (_isMobileFocused ? AppColors.cursorhint : AppColors.borderLight),
                            ),
                            Expanded(
                              child: TextField(
                                focusNode: _mobileFocusNode,
                                controller: _mobileController,
                                keyboardType: TextInputType.phone,
                                maxLength: 10,
                                cursorColor: AppColors.cursorhint,
                                style: GoogleFonts.workSans(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.textMain,
                                ),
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
                      
                      const SizedBox(height: 16),
                      
                      // Password
                      _buildLabel("Password"),
                       const SizedBox(height: 8),
                      Stack(
                        children: [
                          _buildTextField(_passwordController, "Minimum 8 characters", _obscurePassword, _passwordFocusNode, _passwordError),
                           Positioned(
                            right: 0,
                            top: 0,
                            bottom: 0,
                            child: IconButton(
                              onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                              icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility, color: Colors.green.shade700),
                            ),
                          ),
                        ],
                      ),

                       const SizedBox(height: 16),

                       // Confirm Password
                      _buildLabel("Confirm Password"),
                       const SizedBox(height: 8),
                      _buildTextField(_confirmPassController, "Re-enter password", true, _confirmPassFocusNode, _confirmPassError),

                       const SizedBox(height: 16),
                       
                       // Privacy Check
                       Row(
                         crossAxisAlignment: CrossAxisAlignment.start,
                         children: [
                           SizedBox(
                             width: 24,
                             height: 24,
                             child: Checkbox(
                               value: _isPrivacyChecked,
                               onChanged: (val) => setState(() => _isPrivacyChecked = val ?? false),
                               activeColor: AppColors.primaryGreen,
                               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                             ),
                           ),
                           const SizedBox(width: 8),
                           Expanded(
                             child: RichText(
                               text: TextSpan(
                                 style: GoogleFonts.workSans(color: AppColors.textMain.withOpacity(0.8), fontSize: 13),
                                 children: const [
                                   TextSpan(text: "By registering, you agree to our "),
                                   TextSpan(text: "Privacy Policy", style: TextStyle(decoration: TextDecoration.underline, fontWeight: FontWeight.w500)),
                                   TextSpan(text: " and "),
                                   TextSpan(text: "Terms of Service", style: TextStyle(decoration: TextDecoration.underline, fontWeight: FontWeight.w500)),
                                   TextSpan(text: "."),
                                 ],
                               ),
                             ),
                           ),
                         ],
                       ),

                       const SizedBox(height: 32),
                       
                       SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: (state is AuthLoading || !_isPrivacyChecked) ? null : () {
                             // Validation
                             if (_nameController.text.isEmpty) {
                               setState(() => _nameError = true);
                               _nameFocusNode.requestFocus();
                               ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Name is required")));
                               return;
                             }
                             if (_emailController.text.isEmpty || !_emailController.text.contains('@')) {
                               setState(() => _emailError = true);
                               _emailFocusNode.requestFocus();
                               ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Invalid Email")));
                               return;
                             }
                             if (_mobileController.text.length != 10) {
                               setState(() => _mobileError = true);
                               _mobileFocusNode.requestFocus(); 
                               ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Mobile number must be 10 digits")));
                               return;
                             }
                             if (_passwordController.text.length < 8) {
                               setState(() => _passwordError = true);
                               _passwordFocusNode.requestFocus();
                               ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Password must be at least 8 characters")));
                               return;
                             }
                             if (_passwordController.text != _confirmPassController.text) {
                               setState(() => _confirmPassError = true);
                               _confirmPassFocusNode.requestFocus();
                               ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Passwords do not match")));
                               return;
                             }

                             context.read<AuthBloc>().add(RegisterRequestedEvent(
                               fullName: _nameController.text,
                               email: _emailController.text,
                               mobile: _mobileController.text,
                               password: _passwordController.text
                             ));
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryGreen,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: state is AuthLoading 
                             ? const CircularProgressIndicator(color: AppColors.textMain)
                             : Text("Create Account", style: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.bold)),
                        ),
                       ),
                       
                       const SizedBox(height: 16),
                       Row(
                         mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                            Text("Already a member? ", style: GoogleFonts.workSans(fontSize: 16, color: AppColors.textMain.withOpacity(0.7))),
                            InkWell(
                              onTap: () => Navigator.pop(context), // Back to Login
                              child: Text("Log In", style: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                            ),
                         ],
                       ),
                       const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLabel(String text) {
    return Text(text, style: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.textMain));
  }

  Widget _buildTextField(TextEditingController controller, String hint, bool obscure, FocusNode focusNode, bool isError, {TextInputType type = TextInputType.text}) {
    return TextField(
      controller: controller,
      focusNode: focusNode,
      obscureText: obscure,
      keyboardType: type,
      style: GoogleFonts.workSans(fontSize: 16, color: AppColors.textMain, fontWeight: FontWeight.w500),
      cursorColor: AppColors.cursorhint,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey.shade400),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: isError ? AppColors.primaryRed : Colors.grey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: isError ? AppColors.primaryRed : Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: isError ? AppColors.primaryRed : AppColors.cursorhint, width: 2),
        ),
      ),
    );
  }
}
