import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import 'dashboard_screen.dart';
import '../bloc/shop_bloc.dart';
import 'meat_order_details_screen.dart';

class ProductGridScreen extends StatefulWidget {
  final String title;
  final String category; // 'Chicken' or 'Mutton'

  const ProductGridScreen({super.key, this.title = "Chicken Products", this.category = 'Chicken'});

  @override
  State<ProductGridScreen> createState() => _ProductGridScreenState();
}

class _ProductGridScreenState extends State<ProductGridScreen> {
  late String _selectedCategory;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.category; 
    // Trigger load products
    context.read<ShopBloc>().add(LoadProductsEvent(widget.category));
  }

  @override
  Widget build(BuildContext context) {
    // Title is already dynamic based on widget title or category
    final title = "$_selectedCategory Products"; 

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                 // Header
                 Padding(
                   padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                   child: Column(
                     children: [
                       Row(
                         mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           Icon(Icons.location_on, color: AppColors.primaryRed, size: 22),
                           const SizedBox(width: 4),
                           Text("NESAPAKKAM, CHENNAI", style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 0.5, color: AppColors.textMain)),
                           Icon(Icons.keyboard_arrow_down, color: Colors.grey.shade400, size: 20),
                         ],
                       ),
                       const SizedBox(height: 20),
                       // Toggle
                       Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(30)),
                        child: Row(
                          children: [
                            Expanded(child: _buildToggleItem("Groceries", false)),
                            Expanded(child: _buildToggleItem("Meat", true)),
                          ],
                        ),
                      ),
                     ],
                   ),
                 ),

                 // Sub-Category Tabs (Chicken, Mutton, Beef, Fish)
                 Container(
                   height: 40,
                   margin: const EdgeInsets.only(bottom: 16),
                   child: ListView(
                     scrollDirection: Axis.horizontal,
                     padding: const EdgeInsets.symmetric(horizontal: 24),
                     children: [
                       _buildCategoryTab("Chicken"),
                       const SizedBox(width: 12),
                       _buildCategoryTab("Mutton"),
                       const SizedBox(width: 12),
                       _buildCategoryTab("Beef"),
                       const SizedBox(width: 12),
                       _buildCategoryTab("Fish"),
                     ],
                   ),
                 ),
                 
                 // Grid
                 Expanded(
                   child: SingleChildScrollView(
                     padding: const EdgeInsets.symmetric(horizontal: 24),
                     child: Column(
                       children: [
                         Row(
                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                           children: [
                             Text(title, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                             Text("View All", style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.primaryRed)),
                           ],
                         ),
                         const SizedBox(height: 16),
                         BlocBuilder<ShopBloc, ShopState>(
                           builder: (context, state) {
                             if (state is ShopLoading) {
                               return const Center(child: CircularProgressIndicator());
                             } else if (state is ShopError) {
                               return Center(child: Text(state.message));
                             } else if (state is ShopProductsLoaded) {
                                final products = state.products; // Filter by category is handled in Bloc now
                                if (products.isEmpty) {
                                   return  Center(child: Text("No products found", style: GoogleFonts.poppins()));
                                }
                                return GridView.builder(
                                 physics: const NeverScrollableScrollPhysics(),
                                 shrinkWrap: true,
                                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                   crossAxisCount: 2,
                                   mainAxisSpacing: 16,
                                   crossAxisSpacing: 16,
                                   childAspectRatio: 0.8,
                                 ),
                                 itemCount: products.length,
                                 itemBuilder: (context, index) {
                                   return _buildProductCard(products[index]);
                                 },
                               );
                             }
                             return const SizedBox.shrink(); // Initial
                           },
                         ),
                         const SizedBox(height: 100), // Bottom padding for floating nav
                       ],
                     ),
                   ),
                 ),
              ],
            ),
          ),
          
          // Floating Nav
          Positioned(
            left: 20,
            right: 20,
            bottom: 20,
            child: _buildFloatingBottomNavBar(),
          ),
          
          // Back Button Overlay
          Positioned(
            top: 50, left: 16,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4)]),
                child: const Icon(Icons.arrow_back, size: 20, color: Colors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryTab(String category) {
    bool isSelected = _selectedCategory == category;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCategory = category;
        });
        context.read<ShopBloc>().add(LoadProductsEvent(category));
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryRed : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? AppColors.primaryRed : Colors.grey.shade300),
        ),
        child: Text(
          category,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : Colors.grey.shade700,
          ),
        ),
      ),
    );
  }

  Widget _buildToggleItem(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primaryRed : Colors.transparent,
        borderRadius: BorderRadius.circular(24),
        boxShadow: isSelected ? [BoxShadow(color: AppColors.primaryRed.withOpacity(0.3), blurRadius: 4, offset: const Offset(0, 2))] : [],
      ),
      alignment: Alignment.center,
      child: Text(label, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: isSelected ? Colors.white : Colors.grey.shade600)),
    );
  }

  Widget _buildProductCard(Map<String, String> product) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => MeatOrderDetailsScreen(product: product)));
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Image.network(product["image"]!, fit: BoxFit.contain), 
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 4, left: 8, right: 8),
              child: Text(product["name"]!, textAlign: TextAlign.center, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textMain)),
            ),
            if (product["quantity"] != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(product["quantity"]!, style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey)),
              ),
            if (product["quantity"] == null) const SizedBox(height: 12), // Spacer if no qty
          ],
        ),
      ),
    );
  }
  
  // Replicating Navbar for visual consistency
  Widget _buildFloatingBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: AppColors.primaryRed.withOpacity(0.15), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
           _buildNavItem(Icons.storefront, "Shops", 0), 
           _buildNavItem(Icons.list_alt, "My Lists", 1),
           _buildMicButton(),
           _buildNavItem(Icons.shopping_cart, "Cart", 3),
           _buildNavItem(Icons.person, "Profile", 4),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
      final isSelected = index == 0; 
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isSelected ? AppColors.primaryRed : Colors.grey.shade400, size: 26),
          const SizedBox(height: 2),
          Text(label, style: GoogleFonts.workSans(fontSize: 10, fontWeight: FontWeight.w600, color: isSelected ? AppColors.primaryRed : Colors.grey.shade400)),
        ],
      );
  }
  
  Widget _buildMicButton() {
     return Transform.translate(
       offset: const Offset(0, -25),
       child: Container(
         width: 56, height: 56,
         decoration: BoxDecoration(
           color: AppColors.primaryRed,
           shape: BoxShape.circle,
           boxShadow: [BoxShadow(color: AppColors.primaryRed.withOpacity(0.4), blurRadius: 10, offset: const Offset(0, 4))],
           border: Border.all(color: Colors.white, width: 4),
         ),
         child: const Icon(Icons.mic, color: Colors.white, size: 28),
       ),
     );
  }
}
