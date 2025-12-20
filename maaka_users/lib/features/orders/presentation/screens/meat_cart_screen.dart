import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';

class MeatCartScreen extends StatelessWidget {
  const MeatCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: Column(
        children: [
          // Status bar
          Container(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("10:30", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textMain)),
                Row(
                  children: [
                    Icon(Icons.signal_cellular_alt, size: 14, color: AppColors.textMain),
                    const SizedBox(width: 6),
                    Icon(Icons.wifi, size: 14, color: AppColors.textMain),
                    const SizedBox(width: 6),
                    Icon(Icons.battery_full, size: 18, color: AppColors.textMain),
                  ],
                ),
              ],
            ),
          ),
          
          // Header
          Container(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
            child: Column(
              children: [
                // Location and notification
                Row(
                  children: [
                    Icon(Icons.location_on, color: AppColors.primaryRed, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text("Home", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                              const SizedBox(width: 4),
                              Icon(Icons.expand_more, size: 16, color: AppColors.textMain),
                            ],
                          ),
                          Text("12/A, Green Avenue, Nesapakkam...", style: GoogleFonts.inter(fontSize: 12, color: Colors.grey.shade500), maxLines: 1, overflow: TextOverflow.ellipsis),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.grey.shade200),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 2)],
                      ),
                      child: Icon(Icons.notifications_outlined, color: Colors.grey.shade600, size: 20),
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // Category tabs
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          alignment: Alignment.center,
                          child: Text("Groceries", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey.shade600)),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            color: AppColors.primaryRed,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [BoxShadow(color: AppColors.primaryRed.withOpacity(0.3), blurRadius: 4, offset: const Offset(0, 2))],
                          ),
                          alignment: Alignment.center,
                          child: Text("Meat", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Shop header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Maaka Meat Shop", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primaryRed.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text("Nesapakkam", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.primaryRed)),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Meat items
                  _buildMeatItem(
                    "Fresh Mutton Curry Cut",
                    "1 Kg",
                    "With Skin",
                    "https://lh3.googleusercontent.com/aida-public/AB6AXuBBF3TsIG054nn5uzxKJE8CjnW7I0t-MTSwQELn0b_wIAE5dyAhw0qYM_zqwH67AQf7w31E6G3NB3GDFOVzsxd2-VQE3-fjJbIqGHg3yoN4A1IFvm0EnThdngRH-EK9ZkuVb1-IITo8HQiR8pLI6rjowXTBjB43UM57LptRDPOaSU7IHDVyl9PMqJ42V9MpvDZEYOlAXRfAoxBOZgWoEx6vJDpaoxglTgZI0VHZHxDDnha86GTjicGxrUtBXKata-oJGZTYaC9-97Y",
                  ),
                  const SizedBox(height: 16),
                  _buildMeatItem(
                    "Chicken Breast Boneless",
                    "500 g",
                    "Without Skin",
                    null,
                    emoji: "🍗",
                  ),
                  const SizedBox(height: 16),
                  _buildMeatItem(
                    "Premium Beef Steak",
                    "2 Kg",
                    "With Skin",
                    null,
                    emoji: "🥩",
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Add missing items button
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.primaryRed.withOpacity(0.3), width: 2, style: BorderStyle.solid),
                        color: AppColors.primaryRed.withOpacity(0.05),
                      ),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.primaryRed.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Icon(Icons.add, color: AppColors.primaryRed, size: 20),
                          ),
                          const SizedBox(height: 4),
                          Text("Add Missing Items", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.primaryRed)),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
        ],
      ),
      
      // Bottom confirm button
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey.shade200)),
          borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 6, offset: const Offset(0, -4))],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  // Handle confirm order
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryRed,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 4,
                  shadowColor: AppColors.primaryRed.withOpacity(0.3),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Confirm Order", style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(width: 8),
                    Icon(Icons.arrow_forward, size: 16),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMeatItem(String name, String quantity, String skinType, String? imageUrl, {String? emoji}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: imageUrl != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(imageUrl, width: 64, height: 64, fit: BoxFit.cover),
                  )
                : Center(child: Text(emoji ?? "🥩", style: const TextStyle(fontSize: 32))),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Text(quantity, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey.shade600)),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Text(skinType, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey.shade600)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}