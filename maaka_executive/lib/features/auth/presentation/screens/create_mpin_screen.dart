import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';

class CreateMpinScreen extends StatefulWidget {
  const CreateMpinScreen({super.key});

  @override
  State<CreateMpinScreen> createState() => _CreateMpinScreenState();
}

class _CreateMpinScreenState extends State<CreateMpinScreen> {
  // Using 4 fields for simplicity of visual matching, usually 1 invisible field is better for UX, but matching UI here
  // Set New MPIN fields
  final List<TextEditingController> _newMpinControllers = List.generate(4, (index) => TextEditingController());
  final List<FocusNode> _newMpinFocusNodes = List.generate(4, (index) => FocusNode());

  // Confirm MPIN fields
  final List<TextEditingController> _confirmMpinControllers = List.generate(4, (index) => TextEditingController());
  final List<FocusNode> _confirmMpinFocusNodes = List.generate(4, (index) => FocusNode());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      const SizedBox(height: 60),
                      Container(
                        width: 80, height: 80,
                        decoration: BoxDecoration(
                          color: AppColors.salmonRed.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Icon(Icons.badge, size: 40, color: AppColors.salmonRed),
                      ),
                      const SizedBox(height: 24),
                      Text("Set Executive MPIN", style: GoogleFonts.workSans(fontSize: 28, fontWeight: FontWeight.bold, color: const Color(0xFF0F172A))),
                      const SizedBox(height: 8),
                      Text("Secure your executive account access.", style: GoogleFonts.workSans(fontSize: 14, color: Colors.grey.shade500)),
                      
                      const SizedBox(height: 32),
                      Text("For quick and secure login to your executive account", style: GoogleFonts.workSans(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.grey.shade500), textAlign: TextAlign.center),
                      
                      const SizedBox(height: 32),
                      
                      // Set New MPIN
                      Text("Set New MPIN", style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black)),
                      const SizedBox(height: 16),
                      _buildMpinRow(_newMpinControllers, _newMpinFocusNodes),
                      
                      const SizedBox(height: 32),
                      
                      // Confirm MPIN
                      Text("Confirm MPIN", style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black)),
                      const SizedBox(height: 16),
                      _buildMpinRow(_confirmMpinControllers, _confirmMpinFocusNodes),
                    ],
                  ),
                  
                  Column(
                    children: [
                      // Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            // Finish Auth Flow
                            Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (route) => false);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.salmonRed,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            elevation: 8,
                            shadowColor: AppColors.salmonRed.withOpacity(0.2),
                          ),
                          child: Text("Create MPIN", style: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMpinRow(List<TextEditingController> controllers, List<FocusNode> nodes) {
    return Row(
         mainAxisAlignment: MainAxisAlignment.center,
         children: List.generate(4, (index) {
           return Container(
             margin: const EdgeInsets.symmetric(horizontal: 8),
             width: 56, height: 64,
             child: TextField(
               controller: controllers[index],
               focusNode: nodes[index],
               textAlign: TextAlign.center,
               obscureText: true,
               obscuringCharacter: '●',
               keyboardType: TextInputType.number,
               maxLength: 1,
               style: GoogleFonts.workSans(fontSize: 24, fontWeight: FontWeight.bold),
               decoration: InputDecoration(
                 counterText: "",
                 contentPadding: const EdgeInsets.symmetric(vertical: 16),
                 border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                 enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Colors.transparent),), // Transparent as per design image looking like bg boxes
                 focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppColors.salmonRed, width: 2)),
                 filled: true,
                 fillColor: Colors.grey.shade50, // Surface dark/light
                 
                 // Simulating the border behavior from CSS: BG white/dark, Border transparent -> Focus Primary
               ),
               onChanged: (val) {
                 if (val.isNotEmpty && index < 3) {
                   nodes[index + 1].requestFocus();
                 }
                 if (val.isEmpty && index > 0) {
                   nodes[index - 1].requestFocus();
                 }
               },
             ),
           );
         }),
       );
  }
}
