import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';

class OnboardingPage extends StatelessWidget {
  final String title;
  final String description;
  final Widget visualContent;

  const OnboardingPage({
    super.key,
    required this.title,
    required this.description,
    required this.visualContent,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      color: AppColors.backgroundLight, // or context theme
      child: Column(
        children: [
          // Status Bar Placeholder (Visual only as per design)
          SizedBox(height: size.height * 0.08), 
          Expanded(
            flex: 6,
            child: Center(child: visualContent),
          ),
          SizedBox(height: size.height * 0.05), 
          Expanded(
            flex: 6, // Reduced flex since footer is gone
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: size.width * 0.08, vertical: size.height * 0.02),
              child: Column(
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.workSans(
                      fontSize: size.width * 0.065, // ~28 on 375w
                      fontWeight: FontWeight.bold,
                      color: AppColors.textMain,
                      height: 1.2,
                    ),
                  ),
                  SizedBox(height: size.height * 0.02),
                  Text(
                    description,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.workSans(
                      fontSize: size.width * 0.038, // ~14 on 375w
                      color: AppColors.textMain.withOpacity(0.7), // Using textMain with opacity instead of textSub for better consistency if textSub is dark
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
