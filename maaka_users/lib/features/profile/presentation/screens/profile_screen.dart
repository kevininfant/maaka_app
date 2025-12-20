import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/screens/login_screen.dart';
import 'address_management_screen.dart';
import '../../../orders/presentation/screens/my_orders_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundLight.withOpacity(0.95),
        elevation: 0,
        automaticallyImplyLeading: false, // Dashboard handles nav
        title: Text("Profile", style: GoogleFonts.workSans(fontWeight: FontWeight.bold, color: AppColors.textMain)),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text("Edit", style: GoogleFonts.workSans(color: AppColors.primaryGreen, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 8),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: Colors.grey.shade200, height: 1),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        child: Column(
          children: [
            // Profile Header
            Column(
              children: [
                Stack(
                  children: [
                    Container(
                      width: 128, height: 128,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey.shade200,
                        border: Border.all(color: AppColors.primaryGreen.withOpacity(0.2), width: 4),
                        image: const DecorationImage(
                          image: NetworkImage("https://lh3.googleusercontent.com/aida-public/AB6AXuDiG-RyTtFuPDbkGSKX2dt9IDY3E8umyzOdXVMW7pYBZP2PpmiWTVPWcM3VKMfrw-JKX-3Z3wstesJtrVRiwZOCu1db11qOzkvZwEfL9drh7PPXSWWz611rrFkS-t-9FD3GUUph7Dv8SRJkhMJrTRw1VnXgNjcEgo_mh3E-6zofRHPAZX4ZD-ZhJDod3nHIoLCXVBRwpfxiDMMPjR2j71mzLoGezvTlbZpGFz0Z8U5uh0UHC1TvjsZNvj8DLrTgY8tN2VyrEaYjFIfk"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 4, right: 4,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primaryGreen,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.backgroundLight, width: 2),
                        ),
                        child: Text("Member", style: GoogleFonts.workSans(fontSize: 10, fontWeight: FontWeight.bold, color: const Color(0xFF102218))),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text("Alex Johnson", style: GoogleFonts.workSans(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                Text("Joined March 2023", style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey)),
                const SizedBox(height: 12),
                Text("alex.j@example.com", style: GoogleFonts.workSans(fontSize: 16, color: Colors.grey.shade700)),
                Text("+1 555 019 2834", style: GoogleFonts.workSans(fontSize: 16, color: Colors.grey.shade700)),
              ],
            ),
            
            const SizedBox(height: 32),
            
            // Account Section
            _buildSectionHeader("Account"),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade100),
              ),
              child: Column(
                children: [
                   _buildListTile(
                    Icons.location_on, 
                    "My Addresses", 
                    true,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddressManagementScreen())),
                  ),
                  Divider(height: 1, indent: 16, endIndent: 16, color: Colors.grey.shade100),
                  _buildListTile(
                    Icons.shopping_bag, 
                    "My Orders", 
                    true,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MyOrdersScreen())),
                  ),
                  Divider(height: 1, indent: 16, endIndent: 16, color: Colors.grey.shade100),
                  _buildListTile(Icons.credit_card, "Payment Methods", false),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
             // General Section
            _buildSectionHeader("General"),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade100),
              ),
              child: Column(
                children: [
                  _buildListTile(Icons.settings, "Settings", true),
                  Divider(height: 1, indent: 16, endIndent: 16, color: Colors.grey.shade100),
                  _buildListTile(Icons.help, "Help & Support", false),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Logout
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () {
                  // Logout logic could go here
                  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const LoginScreen()), (route) => false);
                },
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Colors.red.shade100)),
                  foregroundColor: Colors.red.shade500,
                ),
                child: Text("Log Out", style: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
             const SizedBox(height: 16),
             Text("Version 1.0.4", style: GoogleFonts.workSans(fontSize: 12, color: Colors.grey.shade400)),
             const SizedBox(height: 100), // Bottom padding for navbar
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Text(title, style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 0.5)),
      ),
    );
  }

  Widget _buildListTile(IconData icon, String title, bool hasNext, {VoidCallback? onTap}) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: AppColors.primaryGreen.withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
        child: Icon(icon, color: AppColors.primaryGreen, size: 20),
      ),
      title: Text(title, style: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.textMain)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: onTap ?? () {},
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    );
  }
}
