import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../bloc/cart_bloc.dart';
import 'review_order_screen.dart';

class CartSummaryScreen extends StatefulWidget {
  const CartSummaryScreen({super.key});

  @override
  State<CartSummaryScreen> createState() => _CartSummaryScreenState();
}

class _CartSummaryScreenState extends State<CartSummaryScreen> {
  final TextEditingController _promoController = TextEditingController();
  double _discount = 0.0;

  void _applyPromoCode() {
    final code = _promoController.text.trim().toUpperCase();
    if (code == 'SAVE10') {
      setState(() => _discount = 10.0);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Promo code applied! \$10 discount'), backgroundColor: AppColors.primaryGreen),
      );
    } else if (code.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Invalid promo code'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundLight,
        elevation: 0,
        centerTitle: true,
        leading: Container(
          margin: const EdgeInsets.only(left: 16),
          decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.textMain),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: Text("Your Cart", style: GoogleFonts.workSans(fontWeight: FontWeight.bold, fontSize: 20, color: AppColors.textMain)),
        actions: [
          TextButton(
            onPressed: () => context.read<CartBloc>().add(ClearCart()),
            child: Text("Clear All", style: GoogleFonts.workSans(fontWeight: FontWeight.bold, color: Colors.red.shade400)),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
           if (state is CartLoading) {
             return const Center(child: CircularProgressIndicator());
           } else if (state is CartError) {
             return Center(child: Text(state.message));
           } else if (state is CartLoaded) {
             final items = state.items;
             final double subtotal = state.totalAmount;
             final double delivery = 2.00;
             final double tax = 0.85;
             final double total = subtotal + delivery + tax - _discount;

             if (items.isEmpty) {
               return const Center(child: Text("Your cart is empty"));
             }

             return Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    children: [
                      // Store Info
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: Colors.grey.shade100)),
                            child: const Icon(Icons.storefront, size: 20, color: AppColors.primaryGreen),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Your Cart from", style: GoogleFonts.workSans(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 0.5)),
                              Text("Maaka Fresh Grocers", style: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Cart Items
                      ...items.asMap().entries.map((entry) {
                         final index = entry.key;
                         final item = entry.value;
                         return _buildCartItem(item, index);
                      }),

                      const SizedBox(height: 16),

                      // Add Missing Items Button
                      OutlinedButton.icon(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          side: BorderSide(color: AppColors.primaryGreen.withOpacity(0.5), style: BorderStyle.none),
                          backgroundColor: AppColors.primaryGreen.withOpacity(0.05),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        icon: const Icon(Icons.add_shopping_cart, color: AppColors.primaryGreen),
                        label: Text("Add Missing Items", style: GoogleFonts.workSans(fontWeight: FontWeight.bold, color: AppColors.primaryGreen)),
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Discount Code - Keep UI static for now
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Discount Code", style: GoogleFonts.workSans(fontWeight: FontWeight.w600, fontSize: 14, color: Colors.grey.shade700)),
                          const SizedBox(height: 8),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey.shade200),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Row(
                              children: [
                                const Icon(Icons.local_offer, color: AppColors.primaryGreen),
                                Expanded(
                                  child: TextField(
                                    controller: _promoController,
                                    decoration: InputDecoration(
                                      hintText: "Enter Promo Code",
                                      hintStyle: GoogleFonts.workSans(color: Colors.grey.shade400),
                                      border: InputBorder.none,
                                      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                                    ),
                                  ),
                                ),
                                TextButton(
                                  onPressed: _applyPromoCode,
                                  child: Text("APPLY", style: GoogleFonts.workSans(fontWeight: FontWeight.bold, color: AppColors.primaryGreen)),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 24),
                      
                      // Price Breakdown
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(border: Border(top: BorderSide(color: Colors.grey.shade200, style: BorderStyle.solid))),
                        child: Column(
                          children: [
                            _buildPriceRow("Subtotal (${items.length} items)", subtotal),
                            const SizedBox(height: 12),
                            _buildPriceRow("Delivery Fee", delivery),
                            const SizedBox(height: 12),
                            _buildPriceRow("Estimated Tax", tax),
                            if (_discount > 0) ...[
                              const SizedBox(height: 12),
                              _buildPriceRow("Discount", -_discount, isDiscount: true),
                            ],
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 100), // Bottom padding
                    ],
                  ),
                ),
                
                // Sticky Footer
                Container(
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.only(topLeft: Radius.circular(32), topRight: Radius.circular(32)),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, -4))],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Total Amount", style: GoogleFonts.workSans(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 0.5)),
                              Text("\$${total.toStringAsFixed(2)}", style: GoogleFonts.workSans(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: AppColors.primaryGreen.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                            child: Text("You save \$${_discount.toStringAsFixed(2)}", style: GoogleFonts.workSans(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primaryGreen)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: () {
                               Navigator.push(context, MaterialPageRoute(builder: (_) => const ReviewOrderScreen()));
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryGreen,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            elevation: 4,
                            shadowColor: AppColors.primaryGreen.withOpacity(0.25),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Proceed to Checkout", style: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.bold)),
                              const SizedBox(width: 12),
                              const Icon(Icons.arrow_forward, size: 20),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
           }
           return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildCartItem(Map<String, dynamic> item, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: AppColors.primaryGreen.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            width: 80, height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(image: NetworkImage(item['image'] ?? ""), fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item['name'], style: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textMain)),
                const SizedBox(height: 4),
                Text(item['description'] ?? "", style: GoogleFonts.workSans(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(color: AppColors.backgroundLight, borderRadius: BorderRadius.circular(20)),
            child: Row(
              children: [
                _buildQtyBtn(Icons.remove, () {
                  // Decrease logic
                  // For now mock remove
                  context.read<CartBloc>().add(RemoveFromCart(index));
                }),
                SizedBox(width: 24, child: Center(child: Text("1", style: GoogleFonts.workSans(fontWeight: FontWeight.bold)))), // Mock Qty 1
                _buildQtyBtn(Icons.add, () {
                   // Add logic
                   context.read<CartBloc>().add(AddToCart(item));
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQtyBtn(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 32, height: 32,
        decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 2)]),
        child: Icon(icon, size: 16, color: AppColors.textMain),
      ),
    );
  }

  Widget _buildPriceRow(String label, double amount, {bool isDiscount = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.w500, color: isDiscount ? AppColors.primaryGreen : Colors.grey)),
        Text("\$${amount.abs().toStringAsFixed(2)}", style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.bold, color: isDiscount ? AppColors.primaryGreen : AppColors.textMain)),
      ],
    );
  }
}

class CartItem {
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  int qty;

  CartItem({required this.name, required this.description, required this.price, required this.qty, required this.imageUrl});
}
