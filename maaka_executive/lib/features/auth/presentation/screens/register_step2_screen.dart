import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import 'register_step3_screen.dart';

class RegisterStep2Screen extends StatefulWidget {
  final String name;
  final String email;
  final String mobile;
  final String password;
  final String vehicleType;

  const RegisterStep2Screen({
    super.key,
    required this.name,
    required this.email,
    required this.mobile,
    required this.password,
    required this.vehicleType,
  });

  @override
  State<RegisterStep2Screen> createState() => _RegisterStep2ScreenState();
}

class _RegisterStep2ScreenState extends State<RegisterStep2Screen> {
  final _addressController = TextEditingController();
  final _aptController = TextEditingController();
  final _cityController = TextEditingController();
  final _zipController = TextEditingController();
  String _selectedState = 'NY';

  void _onSubmit() {
    if (_addressController.text.isEmpty || _cityController.text.isEmpty || _zipController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all required fields")),
      );
      return;
    }

    final fullAddress = "${_addressController.text}, ${_aptController.text}";

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RegisterStep3Screen(
          name: widget.name,
          email: widget.email,
          mobile: widget.mobile,
          password: widget.password,
          vehicleType: widget.vehicleType,
          address: fullAddress,
          city: _cityController.text,
          state: _selectedState,
          zip: _zipController.text,
        ),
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
             ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Registration Successful! Logging in...')),
            );
            Navigator.of(context).pushNamedAndRemoveUntil('/dashboard', (route) => false);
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
                // Top App Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      Container(
                        width: 48, height: 48,
                        decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.transparent),
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back, color: Color(0xFF0D141B)),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          "Registration",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold, color: const Color(0xFF0D141B)),
                        ),
                      ),
                      const SizedBox(width: 48), // Spacer
                    ],
                  ),
                ),
                
                // Progress Indicators
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Account", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey.shade500)),
                          Text("Address", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.salmonRed)), // Using Primary Color
                          Text("Verification", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey.shade500)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(child: Container(height: 6, decoration: BoxDecoration(color: AppColors.salmonRed.withOpacity(0.4), borderRadius: BorderRadius.circular(100)))),
                          const SizedBox(width: 8),
                          Expanded(child: Container(height: 6, decoration: BoxDecoration(color: AppColors.salmonRed, borderRadius: BorderRadius.circular(100)))),
                          const SizedBox(width: 8),
                          Expanded(child: Container(height: 6, decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(100)))),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text("Step 2 of 3", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey.shade500)),
                    ],
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.only(bottom: 100), // Space for bottom bar
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Text(
                            "Where are you based?",
                            style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.bold, color: const Color(0xFF0D141B), height: 1.2),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                          child: Text(
                            "Enter your home address so we can match you with delivery zones in your area.",
                            style: GoogleFonts.inter(fontSize: 16, color: Colors.grey.shade600),
                          ),
                        ),
                        
                        // Use Location Button
                        Padding(
                          padding: const EdgeInsets.all(24),
                          child: Container(
                            width: double.infinity,
                            height: 48,
                            decoration: BoxDecoration(
                              color: AppColors.salmonRed.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.salmonRed.withOpacity(0.2), style: BorderStyle.solid), // Dashed border is tricky in Flutter without package or custom paint, using solid for now or could use CustomPaint
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: () {},
                                borderRadius: BorderRadius.circular(12),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.my_location, color: AppColors.salmonRed, size: 20),
                                    const SizedBox(width: 8),
                                    Text("Use my current location", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.salmonRed)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        
                        // Form
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Column(
                            children: [
                              _buildInput("Address Line 1", "123 Main St", _addressController, icon: Icons.home),
                              const SizedBox(height: 20),
                              _buildInput("Address Line 2 (Optional)", "Apt, Suite, Unit, etc.", _aptController),
                              const SizedBox(height: 20),
                              Row(
                                children: [
                                  Expanded(flex: 3, child: _buildInput("City", "New York", _cityController)),
                                  const SizedBox(width: 16),
                                  Expanded(flex: 2, child: _buildDropdown("State", _selectedState)),
                                ],
                              ),
                              const SizedBox(height: 20),
                              _buildInput("Zip Code", "10001", _zipController, isNumeric: true),
                            ],
                          ),
                        )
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
               onPressed: _onSubmit,
               style: ElevatedButton.styleFrom(
                 backgroundColor: AppColors.salmonRed,
                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                 elevation: 2,
               ),
               child: BlocBuilder<AuthBloc, AuthState>(
                 builder: (context, state) {
                   if (state is AuthLoading) return const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2));
                   return Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       Text("Next Step", style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                       const SizedBox(width: 8),
                       const Icon(Icons.arrow_forward, color: Colors.white, size: 20)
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

  Widget _buildInput(String label, String placeholder, TextEditingController controller, {IconData? icon, bool isNumeric = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF0D141B))),
        const SizedBox(height: 6),
        Stack( // Use stack if icon needs to be absolute right like in design (though suffixIcon usually works)
          children: [
            TextField(
              controller: controller,
              keyboardType: isNumeric ? TextInputType.number : TextInputType.text,
              style: GoogleFonts.inter(fontSize: 16, color: const Color(0xFF0D141B)),
              decoration: InputDecoration(
                hintText: placeholder,
                hintStyle: GoogleFonts.inter(color: Colors.grey.shade400),
                filled: true,
                fillColor: const Color(0xFFF6F7F8),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade200)),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade200)),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppColors.salmonRed)),
              ),
            ),
            if (icon != null)
              Positioned(
                right: 12, top: 14,
                child: Icon(icon, color: Colors.grey.shade400, size: 20),
              )
          ],
        )
      ],
    );
  }

  Widget _buildDropdown(String label, String value) {
     return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF0D141B))),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFF6F7F8),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              icon: Icon(Icons.expand_more, color: Colors.grey.shade400),
              items: ["NY", "CA", "TX", "FL"].map((String val) {
                return DropdownMenuItem<String>(
                  value: val,
                  child: Text(val, style: GoogleFonts.inter(fontSize: 16)),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() => _selectedState = newValue!);
              },
            ),
          ),
        ),
      ],
    );
  }
}
