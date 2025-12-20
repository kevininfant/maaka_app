import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';

class AddressManagementScreen extends StatefulWidget {
  const AddressManagementScreen({super.key});

  @override
  State<AddressManagementScreen> createState() => _AddressManagementScreenState();
}

class _AddressManagementScreenState extends State<AddressManagementScreen> with SingleTickerProviderStateMixin {
  int _selectedAddressIndex = 0;
  late AnimationController _controller;

  final List<Map<String, dynamic>> _addresses = [
    {
      "icon": Icons.home,
      "label": "Home",
      "address": "123 Green St, Apt 4B\nNew York, NY 10012",
      "isDefault": true,
    },
    {
      "icon": Icons.domain,
      "label": "Office",
      "address": "45 Corporate Blvd, Suite 200\nWilmington, DE 19801",
      "isDefault": false,
    },
    {
      "icon": Icons.favorite,
      "label": "Mom's House",
      "address": "89 Suburban Way\nSpringfield, IL 62704",
      "isDefault": false,
    },
    {
      "icon": Icons.fitness_center,
      "label": "City Gym",
      "address": "200 Fit Street\nChicago, IL 60614",
      "isDefault": false,
    },
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundLight.withOpacity(0.95),
        elevation: 0,
        centerTitle: true,
        leading: Container(
          margin: const EdgeInsets.only(left: 8),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.textMain),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: Text("My Addresses", style: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textMain)),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            width: 40, height: 40,
            decoration: BoxDecoration(color: Colors.grey.shade100, shape: BoxShape.circle),
            child: IconButton(
              icon: const Icon(Icons.add, color: AppColors.textMain),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Map Preview
                Container(
                  width: double.infinity,
                  height: 180,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade200),
                    image: const DecorationImage(
                      image: NetworkImage("https://lh3.googleusercontent.com/aida-public/AB6AXuDzxK3DO3lDnBczyzuWmwi3a8nCrhHO1448yz8sH3uOFJqNyHWsZp2wK23fHjyXf7ade_F5u42xa3mjqxY54-JAdypL4He9FuYMOw-CxamcP4Q0q9ADwdSUMseedn3dDxf2_Jlyw5WUsbLUI-lkZkeUR5zDozRcE_bHVInbqBjYfj7llRCsynDWKZ8NJxjacd_s0wM6LDDSa39OoydqvcS73FJjo81lY8qSj8hohwkKn2fChYI1z0H7lv8Y0pcTXqDN98tMcM-4DNE"),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.topCenter, colors: [Colors.black.withOpacity(0.6), Colors.transparent]),
                        ),
                      ),
                      Positioned(
                        bottom: 12, left: 12,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Current Delivery Location", style: GoogleFonts.workSans(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primaryGreen, letterSpacing: 0.5)),
                            const SizedBox(height: 2),
                            Row(
                              children: [
                                const Icon(Icons.location_on, color: Colors.white, size: 16),
                                const SizedBox(width: 4),
                                Text("123 Green St, New York, NY", style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      // Pulse Pin
                      Align(
                        alignment: Alignment.center,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            ScaleTransition(
                              scale: Tween(begin: 1.0, end: 1.5).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut)),
                              child: FadeTransition(
                                opacity: Tween(begin: 0.75, end: 0.0).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut)),
                                child: Container(width: 32, height: 32, decoration: BoxDecoration(color: AppColors.primaryGreen, shape: BoxShape.circle)),
                              ),
                            ),
                            Container(
                              width: 32, height: 32,
                              decoration: BoxDecoration(color: AppColors.primaryGreen, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 4)]),
                              child: const Icon(Icons.shopping_cart, size: 16, color: Color(0xFF102218)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Addresses Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Saved Addresses", style: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                    TextButton(onPressed: (){}, child: Text("MANAGE", style: GoogleFonts.workSans(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primaryGreen))),
                  ],
                ),
                
                const SizedBox(height: 8),
                
                // Address List
                ..._addresses.asMap().entries.map((entry) {
                  int idx = entry.key;
                  var addr = entry.value;
                  bool isSelected = idx == _selectedAddressIndex;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedAddressIndex = idx),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primaryGreen.withOpacity(0.05) : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: isSelected ? AppColors.primaryGreen : Colors.grey.shade200, width: isSelected ? 2 : 1),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                           Padding(
                             padding: const EdgeInsets.only(top: 2),
                             child: Icon(isSelected ? Icons.radio_button_checked : Icons.radio_button_off, size: 20, color: isSelected ? AppColors.primaryGreen : Colors.grey.shade300),
                           ),
                           const SizedBox(width: 16),
                           Expanded(
                             child: Column(
                               crossAxisAlignment: CrossAxisAlignment.start,
                               children: [
                                 Row(
                                   children: [
                                     Icon(addr['icon'], size: 20, color: Colors.grey.shade700),
                                     const SizedBox(width: 8),
                                     Text(addr['label'], style: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                                     if (addr['isDefault']) ...[
                                       const SizedBox(width: 8),
                                       Container(
                                         padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                         decoration: BoxDecoration(color: AppColors.primaryGreen, borderRadius: BorderRadius.circular(4)),
                                         child: Text("DEFAULT", style: GoogleFonts.workSans(fontSize: 10, fontWeight: FontWeight.bold, color: const Color(0xFF102218))),
                                       ),
                                     ]
                                   ],
                                 ),
                                 const SizedBox(height: 4),
                                 Text(addr['address'], style: GoogleFonts.workSans(fontSize: 14, color: Colors.grey.shade600, height: 1.4)),
                               ],
                             ),
                           ),
                           IconButton(onPressed: (){}, icon: Icon(Icons.edit, size: 20, color: Colors.grey.shade400)),
                        ],
                      ),
                    ),
                  );
                }),
                
                const SizedBox(height: 8),
                Center(child: Text("Swipe left on an address to delete", style: GoogleFonts.workSans(fontSize: 12, color: Colors.grey.shade400))),
              ],
            ),
          ),
          
          // Fixed Bottom Button
          Positioned(
            left: 0, right: 0, bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.topCenter, colors: [AppColors.backgroundLight, AppColors.backgroundLight.withOpacity(0)]),
              ),
              child: SizedBox(
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: () {
                     ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Add Address Clicked")));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryGreen,
                    foregroundColor: AppColors.textMain,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 4,
                  ),
                  icon: const Icon(Icons.add_location_alt),
                  label: Text("Add New Address", style: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
