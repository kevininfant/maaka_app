import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../bloc/profile_bloc.dart';
import '../../data/models/profile_data_model.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(LoadProfile());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF9FAFB).withOpacity(0.9),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Profile & Settings", style: GoogleFonts.outfit(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: false,
        actions: [
          TextButton(
            onPressed: () {},
            child: Text("Save", style: GoogleFonts.outfit(color: AppColors.salmonRed, fontWeight: FontWeight.bold)),
          )
        ],
      ),
      body: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          if (state is ProfileLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProfileError) {
             return Center(child: Text("Error: ${state.message}"));
          } else if (state is ProfileLoaded) {
             final profile = state.profile;
             return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Column(
                children: [
                  // Profile Header
                  Column(
                    children: [
                      Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          Container(
                            width: 96, height: 96,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 4),
                              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10)]
                            ),
                            child: ClipOval(child: Image.network('https://i.pravatar.cc/300?img=11', fit: BoxFit.cover)),
                          ),
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: AppColors.salmonRed,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2)
                            ),
                            child: const Icon(Icons.edit, color: Colors.white, size: 14),
                          )
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(profile.name, style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.bold)),
                      Text("Joined ${profile.joinedDate}", style: GoogleFonts.outfit(fontSize: 14, color: Colors.grey)),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildTag("Active", Colors.green),
                          const SizedBox(width: 8),
                          _buildTag("${profile.rating} ★ Rating", Colors.grey.shade600, bgColor: Colors.grey.shade100),
                        ],
                      )
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Availability Toggle
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade200)
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                             Container(
                               padding: const EdgeInsets.all(8),
                               decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(8)),
                               child: Icon(Icons.schedule, color: Colors.blue.shade600, size: 20),
                             ),
                             const SizedBox(width: 12),
                             Column(
                               crossAxisAlignment: CrossAxisAlignment.start,
                               children: [
                                 Text("Accepting Orders", style: GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 14)),
                                 Text("Toggle your availability status", style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
                               ],
                             )
                          ],
                        ),
                        Switch(
                          value: true, 
                          onChanged: (val) {},
                          activeColor: AppColors.salmonRed,
                        )
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Personal Info
                  _buildSectionHeader("Personal Info"),
                  const SizedBox(height: 12),
                  _buildTextField("Full Name", "person_outline", profile.name),
                  const SizedBox(height: 12),
                  _buildTextField("Email Address", "email_outlined", profile.email, icon: Icons.email_outlined),
                  const SizedBox(height: 12),
                  _buildTextField("Phone Number", "phone_outlined", profile.mobile),
                  const SizedBox(height: 12),
                  _buildDropdownField("Vehicle Type", "two_wheeler_outlined", profile.vehicleType),
                  
                  const SizedBox(height: 32),
                  
                  // Preferences
                  _buildSectionHeader("Preferences"),
                  const SizedBox(height: 12),
                  _buildMenuButton(Icons.notifications_outlined, "Notifications", Colors.orange),
                  const SizedBox(height: 12),
                  _buildMenuButton(Icons.folder_shared_outlined, "My Documents", Colors.purple, trailing: _buildVerifiedTag()),
                  const SizedBox(height: 12),
                  _buildMenuButton(Icons.account_balance_outlined, "Bank Details", Colors.teal),
                  
                  const SizedBox(height: 32),
                  
                  // Support
                  _buildSectionHeader("Support"),
                  const SizedBox(height: 12),
                  _buildMenuButton(Icons.help_outline, "Help & Support", Colors.grey),
                  const SizedBox(height: 12),
                  _buildMenuButton(Icons.policy_outlined, "Terms & Privacy", Colors.grey),
                  
                  const SizedBox(height: 32),
                  
                  // Logout
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.logout, color: Colors.red),
                      label: Text("Log Out", style: GoogleFonts.outfit(color: Colors.red, fontWeight: FontWeight.w600)),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: BorderSide(color: Colors.red.shade100),
                        backgroundColor: Colors.red.shade50,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  Text("App Version 2.4.1 (Build 890)", style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey.shade400)),
                  const SizedBox(height: 100), // Bottom padding
                ],
              ),
            );
          }
           return const SizedBox.shrink();
        }
      ),
    );
  }

  Widget _buildTag(String text, Color color, {Color? bgColor}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor ?? color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(text, style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w600, color: color)),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(title.toUpperCase(), style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 0.5)),
    );
  }

  Widget _buildTextField(String label, String iconName, String value, {IconData? icon}) {
    // Mapping string icon names to Icons for demo since we can't reflect dynamic strings to Icons easily without a map
    IconData buildIcon;
    if (icon != null) {
      buildIcon = icon;
    } else {
      switch (iconName) {
        case 'person_outline': buildIcon = Icons.person_outline; break;
        case 'phone_outlined': buildIcon = Icons.phone_outlined; break;
        default: buildIcon = Icons.circle;
      }
    }
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4.0, bottom: 4.0),
          child: Text(label, style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey.shade700)),
        ),
        TextField(
          controller: TextEditingController(text: value),
          decoration: InputDecoration(
            prefixIcon: Icon(buildIcon, color: Colors.grey),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade200)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade200)),
          ),
          style: GoogleFonts.outfit(fontSize: 14),
        )
      ],
    );
  }

  Widget _buildDropdownField(String label, String iconName, String value) {
     return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4.0, bottom: 4.0),
          child: Text(label, style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey.shade700)),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
             color: Colors.white,
             borderRadius: BorderRadius.circular(12),
             border: Border.all(color: Colors.grey.shade200)
          ),
          child: Row(
            children: [
              const Icon(Icons.two_wheeler_outlined, color: Colors.grey),
              const SizedBox(width: 12),
              Expanded(child: Text(value, style: GoogleFonts.outfit(fontSize: 14))),
              const Icon(Icons.expand_more, color: Colors.grey)
            ],
          ),
        )
      ],
    );
  }

  Widget _buildMenuButton(IconData icon, String title, MaterialColor color, {Widget? trailing}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200)
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: color.shade50, borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: color.shade600, size: 20),
          ),
          const SizedBox(width: 16),
          Text(title, style: GoogleFonts.outfit(fontWeight: FontWeight.w500)),
          const Spacer(),
          if (trailing != null) trailing,
          const Icon(Icons.chevron_right, color: Colors.grey)
        ],
      ),
    );
  }

  Widget _buildVerifiedTag() {
    return Row(
      children: [
        Container(width: 8, height: 8, decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle)),
        const SizedBox(width: 4),
        Text("Verified", style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
        const SizedBox(width: 8),
      ],
    );
  }
}
