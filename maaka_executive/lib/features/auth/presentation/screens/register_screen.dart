import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import 'register_step2_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileController = TextEditingController();
  final _passwordController = TextEditingController();
  String _vehicleType = 'Bike';
  bool _agreedToTerms = true;
  bool _obscurePassword = true;

  void _onRegister() {
    if (_agreedToTerms) {
      if (_nameController.text.isEmpty || _emailController.text.isEmpty || _mobileController.text.isEmpty || _passwordController.text.isEmpty) {
         ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please fill all fields")),
        );
        return;
      }

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => RegisterStep2Screen(
            name: _nameController.text,
            email: _emailController.text,
            mobile: _mobileController.text,
            password: _passwordController.text,
            vehicleType: _vehicleType,
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please agree to the terms and conditions")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC), // background-light
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center( // Center horizontally
                    child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 450),
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(40), // sm:rounded-[2.5rem]
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        )
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Header
                        Container(
                          width: 64, height: 64,
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(Icons.local_shipping_rounded, size: 32, color: Colors.blue.shade600),
                        ),
                        const SizedBox(height: 16),
                        Text("Executive Sign Up", style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.bold, color: const Color(0xFF1E293B))),
                        const SizedBox(height: 4),
                        Text("Create your account to start earning", style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF64748B))),
                        const SizedBox(height: 32),
  
                        // Form
                        _buildTextField("FULL NAME", Icons.person_outline_rounded, _nameController, "John Doe"),
                        const SizedBox(height: 16),
                        _buildTextField("EMAIL ADDRESS", Icons.mail_outline_rounded, _emailController, "john@example.com", keyboardType: TextInputType.emailAddress),
                        const SizedBox(height: 16),
                        _buildTextField("MOBILE NUMBER", Icons.phone_iphone_rounded, _mobileController, "+1 234 567 8900", keyboardType: TextInputType.phone),
                        const SizedBox(height: 16),
                        _buildPasswordField(),
                        const SizedBox(height: 16),
                        
                        // Vehicle Type
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text("VEHICLE TYPE", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF64748B), letterSpacing: 0.5)),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Expanded(child: _buildVehicleRadio("Bike", Icons.two_wheeler_rounded)),
                            const SizedBox(width: 12),
                            Expanded(child: _buildVehicleRadio("Van", Icons.local_shipping_rounded)),
                          ],
                        ),
                        
                        const SizedBox(height: 20),
                        
                        // Terms
                        Row(
                          children: [
                            SizedBox(
                              height: 24, width: 24,
                              child: Checkbox(
                                value: _agreedToTerms,
                                activeColor: AppColors.salmonRed,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                                onChanged: (val) => setState(() => _agreedToTerms = val!),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: RichText(
                                text: TextSpan(
                                  style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF64748B)),
                                  children: [
                                    const TextSpan(text: "I agree to the "),
                                    TextSpan(text: "Terms of Service", style: TextStyle(color: AppColors.salmonRed, decoration: TextDecoration.underline)),
                                    const TextSpan(text: " and "),
                                    TextSpan(text: "Privacy Policy", style: TextStyle(color: AppColors.salmonRed, decoration: TextDecoration.underline)),
                                    const TextSpan(text: "."),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Register Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _onRegister,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.salmonRed,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              elevation: 5,
                              shadowColor: AppColors.salmonRed.withOpacity(0.4)
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("Next Step", style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                                const SizedBox(width: 8),
                                const Icon(Icons.arrow_forward_rounded, size: 20, color: Colors.white)
                              ],
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 24),
                        Row(children: [Expanded(child: Divider(color: Colors.grey.shade300)), Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Text("OR REGISTER WITH", style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.grey))), Expanded(child: Divider(color: Colors.grey.shade300))]),
                        const SizedBox(height: 24),
                        
                        // Social Buttons
                        Row(
                          children: [
                            Expanded(child: _buildSocialButton("Google", "https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_%22G%22_logo.svg/1200px-Google_%22G%22_logo.svg.png")), 
                            const SizedBox(width: 16),
                            Expanded(child: _buildSocialButton("Apple", "https://upload.wikimedia.org/wikipedia/commons/f/fa/Apple_logo_black.svg")),
                          ],
                        ),
                        
                        const SizedBox(height: 32),
                        
                        // Login Link
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Already have an account? ", style: GoogleFonts.inter(fontSize: 14, color: const Color(0xFF64748B))),
                            GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: Text("Log In", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.salmonRed)),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, IconData icon, TextEditingController controller, String placeholder, {TextInputType keyboardType = TextInputType.text}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 6),
          child: Text(label, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF64748B), letterSpacing: 0.5)),
        ),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          style: GoogleFonts.inter(fontSize: 14),
          decoration: InputDecoration(
            hintText: placeholder,
            hintStyle: GoogleFonts.inter(color: Colors.grey.shade400),
            prefixIcon: Icon(icon, color: const Color(0xFF64748B), size: 20),
            filled: true,
            fillColor: const Color(0xFFF8FAFC),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppColors.salmonRed)),
            contentPadding: const EdgeInsets.symmetric(vertical: 16),
          ),
        )
      ],
    );
  }

  Widget _buildPasswordField() {
     return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 6),
          child: Text("PASSWORD", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF64748B), letterSpacing: 0.5)),
        ),
        TextField(
          controller: _passwordController,
          obscureText: _obscurePassword,
          style: GoogleFonts.inter(fontSize: 14),
          decoration: InputDecoration(
            hintText: "••••••••",
            hintStyle: GoogleFonts.inter(color: Colors.grey.shade400),
            prefixIcon: const Icon(Icons.lock_outline_rounded, color: Color(0xFF64748B), size: 20),
            suffixIcon: IconButton(
              icon: Icon(_obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: const Color(0xFF64748B)),
              onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
            ),
            filled: true,
            fillColor: const Color(0xFFF8FAFC),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppColors.salmonRed)),
            contentPadding: const EdgeInsets.symmetric(vertical: 16),
          ),
        )
      ],
    );
  }

  Widget _buildVehicleRadio(String value, IconData icon) {
    bool isSelected = _vehicleType == value;
    return GestureDetector(
      onTap: () => setState(() => _vehicleType = value),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.salmonRed.withOpacity(0.05) : Colors.transparent,
          border: Border.all(color: isSelected ? AppColors.salmonRed : Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isSelected ? AppColors.salmonRed : Colors.grey.shade600, size: 20),
            const SizedBox(width: 8),
            Text(value, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: isSelected ? AppColors.salmonRed : const Color(0xFF1E293B))),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialButton(String label, String iconUrl) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Basic check for icon vs text just for the demo placeholder
          Icon(label == "Google" ? Icons.g_mobiledata : Icons.apple, size: 24),
          const SizedBox(width: 8),
          Text(label, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: const Color(0xFF1E293B))),
        ],
      ),
    );
  }
}
