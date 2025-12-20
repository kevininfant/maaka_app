import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../bloc/cart_bloc.dart';
import 'cart_summary_screen.dart';

class MyCartsScreen extends StatefulWidget {
  final String category;
  const MyCartsScreen({super.key, this.category = 'Groceries'});

  @override
  State<MyCartsScreen> createState() => _MyCartsScreenState();
}

class _MyCartsScreenState extends State<MyCartsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CartBloc>().add(LoadActiveCarts());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundLight.withOpacity(0.8),
        elevation: 0,
        centerTitle: true,
        leading: Container(
          margin: const EdgeInsets.only(left: 16),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.textMain),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: Text("My ${widget.category} Carts", style: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textMain)),
      ),
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
           if (state is CartLoading) {
             return const Center(child: CircularProgressIndicator());
           } else if (state is ActiveCartsLoaded) {
             return _buildContent(state.activeCarts);
           } else if (state is CartError) {
             return Center(child: Text(state.message));
           }
           return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildContent(List<Map<String, dynamic>> items) {
     if (items.isEmpty) {
        return const Center(child: Text("No active carts"));
     }
     return ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Active Carts", style: GoogleFonts.workSans(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textMain)),
              Text("${items.length} Shops", style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 20),
          
          ...items.map((cart) => _buildCartCard(
            context,
            storeName: cart['storeName'],
            itemsCount: cart['itemsCount'],
            total: cart['total'],
            icon: _getIconData(cart['icon']),
            iconColor: Color(cart['iconColor']),
            iconBg: Color(cart['iconBg']),
            images: List<String>.from(cart['images']),
            moreCount: cart['moreCount'] ?? 0,
          )),
        ],
      );
  }

  IconData _getIconData(String name) {
    if (name == 'storefront') return Icons.storefront;
    if (name == 'bakery_dining') return Icons.bakery_dining;
    if (name == 'water_drop') return Icons.water_drop;
    return Icons.shopping_cart;
  }

  Widget _buildCartCard(BuildContext context, {
    required String storeName,
    required String itemsCount,
    required String total,
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required List<String> images,
    int moreCount = 0,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(50), border: Border.all(color: iconColor.withOpacity(0.1))), child: Icon(icon, color: iconColor, size: 24)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(storeName, style: GoogleFonts.workSans(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.textMain)),
                    Text("$itemsCount • $total", style: GoogleFonts.workSans(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey)),
                  ],
                ),
              ),
              Container(padding: const EdgeInsets.all(4), decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(20)), child: const Icon(Icons.chevron_right, size: 16, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 64,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: moreCount > 0 ? images.length + 1 : images.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                if (index == images.length && moreCount > 0) {
                   return Container(
                     width: 64, height: 64,
                     decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
                     alignment: Alignment.center,
                     child: Text("+$moreCount", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
                   );
                }
                return Container(
                  width: 64, height: 64,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.grey.shade100,
                    border: Border.all(color: Colors.grey.shade200),
                    image: DecorationImage(image: NetworkImage(images[index]), fit: BoxFit.cover),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    side: BorderSide(color: Colors.grey.shade200),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    foregroundColor: AppColors.textMain,
                  ),
                  child: Text("Continue Shopping", style: GoogleFonts.workSans(fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartSummaryScreen())),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    backgroundColor: AppColors.primaryGreen,
                    foregroundColor: AppColors.textMain,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text("View Cart", style: GoogleFonts.workSans(fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
