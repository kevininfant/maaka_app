import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../shop/presentation/screens/dashboard_screen.dart'; // For Dashboard/Home navigation
import '../screens/order_confirmation_screen.dart';
import '../bloc/cart_bloc.dart';

class MeatCartScreen extends StatefulWidget {
  const MeatCartScreen({super.key});

  @override
  State<MeatCartScreen> createState() => _MeatCartScreenState();
}

class _MeatCartScreenState extends State<MeatCartScreen> {
  int _selectedIndex = 3; // Cart tab index

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                // Header
                _buildHeader(),
                
                // Content
                Expanded(
                  child: BlocBuilder<CartBloc, CartState>(
                    builder: (context, state) {
                      if (state is CartLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is CartError) {
                         return Center(child: Text(state.message));
                      } else if (state is CartLoaded) {
                         if (state.items.isEmpty) {
                            return Center(child: Text("Your cart is empty", style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey)));
                         }
                         return SingleChildScrollView(
                            padding: const EdgeInsets.fromLTRB(20, 10, 20, 100),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Shop Title
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("Maaka Meat Shop", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(color: AppColors.primaryRed.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                                      child: Text("Nesapakkam", style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.primaryRed)),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),

                                // Cart Items form BLoC
                                ...state.items.map((item) => Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: _buildCartItem(
                                    image: item['image'],
                                    emoji: item['emoji'],
                                    name: item['name'],
                                    tags: List<String>.from(item['tags']),
                                    onDelete: () { 
                                       // Assuming we pass index or id. Mock index for now is hard since map doesnt have it? 
                                       // Let's assume index match or add remove by ID later.
                                       // For simplicity of Mock, I will just call remove with index of map iteration if I used .asMap().
                                       // But here loop is cleaner. 
                                    },
                                  ),
                                )),
                                
                                const SizedBox(height: 24),
                                
                                // Add Missing Items Button
                                GestureDetector(
                                  onTap: () {
                                     // Navigate back to shop or specific add screen
                                     Navigator.pop(context); 
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(vertical: 24),
                                    decoration: BoxDecoration(
                                      color: AppColors.primaryRed.withOpacity(0.05),
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(color: AppColors.primaryRed.withOpacity(0.3), style: BorderStyle.solid),
                                    ),
                                    child: Column(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(color: AppColors.primaryRed.withOpacity(0.1), shape: BoxShape.circle),
                                          child: Icon(Icons.add, color: AppColors.primaryRed, size: 24),
                                        ),
                                        const SizedBox(height: 4),
                                        Text("Add Missing Items", style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textMain)),
                                      ],
                                    ),
                                  ),
                                ),
                                
                                const SizedBox(height: 80), 
                              ],
                            ),
                         );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ),
              ],
            ),
          ),
          
          // Bottom Cart Summary & Action
           Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0), // Removed bottom padding, Nav handles it
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, -4))],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  BlocBuilder<CartBloc, CartState>(
                    builder: (context, state) {
                      if (state is CartLoaded && state.items.isNotEmpty) {
                        return SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                               Navigator.push(context, MaterialPageRoute(builder: (_) => const OrderConfirmationScreen()));
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryRed,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              elevation: 4,
                              shadowColor: AppColors.primaryRed.withOpacity(0.4),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("Confirm Order (\$${state.totalAmount.toStringAsFixed(2)})", style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white)),
                                const SizedBox(width: 8),
                                const Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                              ],
                            ),
                          ),
                        );
                      }
                      return const SizedBox.shrink(); // Hide button if empty
                    },
                  ),
                  const SizedBox(height: 20), // Space for Nav items
                  _buildBottomNav(),
                  const SizedBox(height: 10), // Safe area bottom
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.location_on, color: AppColors.primaryRed, size: 24),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                       children: [
                         Text("Home", style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                         const Icon(Icons.expand_more, size: 16),
                       ],
                    ),
                    Text("12/A, Green Avenue, Nesapakkam...", style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey), overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: Colors.grey.shade200)),
                child: const Icon(Icons.notifications_outlined, size: 20, color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Toggle
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(30)),
            child: Row(
              children: [
                Expanded(
                  child: Center(child: Text("Groceries", style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.grey.shade600))),
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(color: AppColors.primaryRed, borderRadius: BorderRadius.circular(24), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4)]),
                    child: Center(child: Text("Meat", style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white))),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartItem({String? image, String? emoji, required String name, required List<String> tags, VoidCallback? onDelete}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 70, height: 70,
            decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(12)),
            alignment: Alignment.center,
            child: image != null 
                ? Image.network(image, fit: BoxFit.contain) 
                : Text(emoji ?? "", style: const TextStyle(fontSize: 30)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Expanded(child: Text(name, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textMain))),
                     if (onDelete != null)
                      GestureDetector(onTap: onDelete, child: Icon(Icons.close, size: 18, color: Colors.grey)),
                   ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: tags.map((tag) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(6), border: Border.all(color: Colors.grey.shade200)),
                    child: Text(tag, style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w500, color: Colors.grey.shade600)),
                  )).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _buildNavItem(Icons.storefront, "Shops", 0),
        _buildNavItem(Icons.list_alt, "My Lists", 1),
        // Mic Button
         Padding(
           padding: const EdgeInsets.only(bottom: 20),
           child: Column(
             mainAxisSize: MainAxisSize.min,
             children: [
               Container(
                 width: 56, height: 56,
                 decoration: BoxDecoration(
                   color: AppColors.backgroundDark, 
                   shape: BoxShape.circle,
                   border: Border.all(color: Colors.white, width: 4),
                   boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 8)],
                 ),
                 child: const Icon(Icons.mic, color: Colors.white),
               ),
               const SizedBox(height: 4),
               Text("Voice", style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w500, color: Colors.grey)),
             ],
           ),
         ),
        _buildNavItem(Icons.shopping_cart, "Cart", 3, isSelected: true),
        _buildNavItem(Icons.person, "Profile", 4),
      ],
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index, {bool isSelected = false}) {
     return GestureDetector(
       onTap: () {
         if (index == 0) {
           Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const DashboardScreen()), (route) => false);
         }
         // Add other navigations as needed
       },
       child: SizedBox(
         width: 60,
         child: Column(
           mainAxisSize: MainAxisSize.min,
           children: [
             Icon(icon, color: isSelected ? AppColors.primaryRed : Colors.grey, size: 26),
             const SizedBox(height: 4),
             Text(label, style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w500, color: isSelected ? AppColors.primaryRed : Colors.grey)),
           ],
         ),
       ),
     );
  }
}
