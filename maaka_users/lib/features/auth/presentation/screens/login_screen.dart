import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../bloc/auth_bloc.dart';
import 'mobile_entry_screen.dart';
import 'register_screen.dart';

import '../../../shop/presentation/screens/dashboard_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isMpinTab = true;
  bool _isPasswordVisible = false;
  
  final List<TextEditingController> _mpinControllers = List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _mpinFocusNodes = List.generate(4, (_) => FocusNode());
  
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();

  bool _mpinError = false;
  bool _emailError = false;
  bool _passwordError = false;

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < 4; i++) {
        _mpinFocusNodes[i].addListener(() {
            if (_mpinFocusNodes[i].hasFocus) setState(() => _mpinError = false);
        });
    }
    _emailFocusNode.addListener(() { if (_emailFocusNode.hasFocus) setState(() => _emailError = false); });
    _passwordFocusNode.addListener(() { if (_passwordFocusNode.hasFocus) setState(() => _passwordError = false); });
  }

  @override
  void dispose() {
    for (var node in _mpinFocusNodes) { node.dispose(); }
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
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
          body: SingleChildScrollView(
            child: SizedBox(
              height: MediaQuery.of(context).size.height,
              child: Column(
                children: [
                   const SizedBox(height: 80),
                   Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: AppColors.primaryGreen.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Center(child: Icon(Icons.local_mall, size: 40, color: AppColors.primaryGreen)),
                  ),
                  const SizedBox(height: 24),
                   Text("Welcome to Maaka", style: GoogleFonts.workSans(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                   const SizedBox(height: 8),
                   Text("Fresh groceries & meat delivered straight to your door.", style: GoogleFonts.workSans(color: AppColors.textSub)),
                   
                   const SizedBox(height: 40),
                   
                   // Tabs
                   Padding(
                     padding: const EdgeInsets.symmetric(horizontal: 24.0),
                     child: Container(
                       padding: const EdgeInsets.all(4),
                       decoration: BoxDecoration(
                         color: Colors.green.shade50,
                         borderRadius: BorderRadius.circular(12),
                       ),
                       child: Row(
                         children: [
                           Expanded(child: _buildTab("MPIN", _isMpinTab, () => setState(() => _isMpinTab = true))),
                           Expanded(child: _buildTab("Password", !_isMpinTab, () => setState(() => _isMpinTab = false))),
                         ],
                       ),
                     ),
                   ),
                   
                   const SizedBox(height: 24),
                   
                   if (_isMpinTab) _buildMpinView(state) else _buildPasswordView(state),
                   
                   const Spacer(),
                   Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       const Text("Don't have an account? ", style: TextStyle(color: Colors.grey)),
                       GestureDetector(
                         onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen())),
                         child: const Text("Register", style: TextStyle(color: AppColors.primaryGreen, fontWeight: FontWeight.bold)),
                       ),
                     ],
                   ),
                   const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTab(String title, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          boxShadow: isSelected ? [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 2, offset: const Offset(0, 1))] : [],
        ),
        child: Center(
          child: Text(
            title,
            style: GoogleFonts.workSans(
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.green.shade700 : Colors.grey,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMpinView(AuthState state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          Text("Enter your 4-digit security PIN", style: GoogleFonts.workSans(color: AppColors.textSub, fontWeight: FontWeight.w500)),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(4, (index) {
              return SizedBox(
                width: 60,
                height: 60,
                child: TextField(
                  controller: _mpinControllers[index],
                  focusNode: _mpinFocusNodes[index],
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  maxLength: 1,
                  obscureText: true,
                  style: GoogleFonts.workSans(fontSize: 24, fontWeight: FontWeight.bold),
                  cursorColor: AppColors.cursorhint,
                  decoration: InputDecoration(
                    counterText: "",
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: _mpinError ? AppColors.primaryRed : Colors.grey)),
                    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: _mpinError ? AppColors.primaryRed : Colors.grey.shade300)),
                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: _mpinError ? AppColors.primaryRed : AppColors.cursorhint, width: 2)),
                  ),
                   onChanged: (val) {
                      if (val.isNotEmpty && index < 3) {
                        FocusScope.of(context).nextFocus();
                      }
                      if (_mpinError) setState(() => _mpinError = false);
                    },
                ),
              );
            }),
          ),
          const SizedBox(height: 12),
          Align(alignment: Alignment.centerRight, child: Text("Forgot MPIN?", style: GoogleFonts.workSans(color: AppColors.primaryGreen))),
          const SizedBox(height: 24),
           SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: state is AuthLoading ? null : () {
                           String mpin = _mpinControllers.map((e) => e.text).join();
                           if (mpin.length != 4) {
                             setState(() => _mpinError = true);
                             _mpinFocusNodes[0].requestFocus();
                             ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please enter a valid 4-digit MPIN")));
                             return;
                           }
                           context.read<AuthBloc>().add(LoginWithMpinEvent(mpin));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryGreen,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          foregroundColor: Colors.white, // White text on green
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: state is AuthLoading 
                             ? const CircularProgressIndicator(color: Colors.white)
                             : Text(
                                "Login with MPIN",
                                style: GoogleFonts.workSans(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
           const SizedBox(height: 24),
           // Face ID
           Column(
             children: [
               CircleAvatar(
                 radius: 24,
                 backgroundColor: Colors.white,
                 child: Icon(Icons.face, color: AppColors.primaryGreen, size: 30),
               ),
               const SizedBox(height: 8),
               const Text("Use FaceID", style: TextStyle(color: Colors.grey, fontSize: 12)),
             ],
           ),
        ],
      ),
    );
  }

  Widget _buildPasswordView(AuthState state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          // Email Field
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
              child: Text(
                "Email Address",
                style: GoogleFonts.workSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade700,
                ),
              ),
            ),
          ),
          TextField(
            controller: _emailController,
            focusNode: _emailFocusNode,
            cursorColor: AppColors.cursorhint,
            style: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.textMain),
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.email_outlined, color: Colors.grey),
              hintText: "example@email.com",
              hintStyle: TextStyle(color: Colors.grey.shade300),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 16),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: _emailError ? AppColors.primaryRed : Colors.grey)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: _emailError ? AppColors.primaryRed : Colors.grey.shade300)),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: _emailError ? AppColors.primaryRed : AppColors.cursorhint, width: 2)),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Password Field
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
              child: Text(
                "Password",
                style: GoogleFonts.workSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade700,
                ),
              ),
            ),
          ),
           TextField(
            controller: _passwordController,
            focusNode: _passwordFocusNode,
            obscureText: !_isPasswordVisible,
            cursorColor: AppColors.cursorhint,
            style: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.textMain),
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.lock_outline, color: Colors.grey),
              suffixIcon: IconButton(
                icon: Icon(
                  _isPasswordVisible ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                  color: Colors.grey,
                ),
                onPressed: () {
                  setState(() {
                    _isPasswordVisible = !_isPasswordVisible;
                  });
                },
              ),
              hintText: "Enter your password",
              hintStyle: TextStyle(color: Colors.grey.shade300),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 16),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: _passwordError ? AppColors.primaryRed : Colors.grey)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: _passwordError ? AppColors.primaryRed : Colors.grey.shade300)),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: _passwordError ? AppColors.primaryRed : AppColors.cursorhint, width: 2)),
            ),
          ),
          const SizedBox(height: 12),
          Align(alignment: Alignment.centerRight, child: Text("Forgot Password?", style: GoogleFonts.workSans(color: AppColors.primaryGreen))),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                if (_emailController.text.isEmpty || !_emailController.text.contains('@')) {
                  setState(() => _emailError = true);
                  _emailFocusNode.requestFocus();
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Invalid Email")));
                  return;
                }
                if (_passwordController.text.isEmpty) {
                  setState(() => _passwordError = true);
                  _passwordFocusNode.requestFocus();
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Enter password")));
                  return;
                }
                // Call Bloc Login Event here if needed, generic handler for now
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Login feature not connected in this demo setup yet, but validation works!")));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryGreen,
                padding: const EdgeInsets.symmetric(vertical: 16),
                foregroundColor: Colors.white, // Changed to white as per green button style usually
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text("Sign In", style: GoogleFonts.workSans(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}
