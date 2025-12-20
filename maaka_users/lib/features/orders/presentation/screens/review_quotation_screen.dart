import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../shop/presentation/screens/dashboard_screen.dart';
import 'record_payment_screen.dart';

class ReviewQuotationScreen extends StatefulWidget {
  const ReviewQuotationScreen({super.key});

  @override
  State<ReviewQuotationScreen> createState() => _ReviewQuotationScreenState();
}

class _ReviewQuotationScreenState extends State<ReviewQuotationScreen> {
  int _alternativeGroupVal = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50, // "background-light" #F3F4F6
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.transparent, shape: BoxShape.circle),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black87),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Review Quotation", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
            Text("Order ID: #ORD-4121", style: GoogleFonts.inter(fontSize: 12, color: Colors.grey.shade500)),
          ],
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Available Items
                Text("AVAILABLE (4)", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.green.shade600, letterSpacing: 1)),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade100)),
                  child: Column(
                    children: [
                      _buildAvailableItem("Rice", "1 kg", "₹ 52"),
                      _buildDivider(),
                      _buildAvailableItem("Sunflower Oil", "1 L", "₹ 130"),
                      _buildDivider(),
                      _buildAvailableItem("Medimix soap", "3 x 100g", "₹ 110"),
                      _buildDivider(),
                      _buildAvailableItem("Aavin Milk", "500 ml", "₹ 35"),
                    ],
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Not Available Items
                Text("NOT AVAILABLE (1)", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.red.shade500, letterSpacing: 1)),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.red.shade100)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Aachi Masala", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.red.shade900)),
                              Text("Out of Stock", style: GoogleFonts.inter(fontSize: 12, color: Colors.red.shade400)),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Radio<int>(
                            value: 1, 
                            groupValue: _alternativeGroupVal, 
                            onChanged: (v) => setState(() => _alternativeGroupVal = v!),
                            activeColor: AppColors.primaryGreen, // Using primary green for selection
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          Text("Alternative: Sakthi Masala", style: GoogleFonts.inter(fontSize: 12, color: Colors.black87)),
                        ],
                      ),
                      Row(
                        children: [
                          Radio<int>(
                            value: 2, 
                            groupValue: _alternativeGroupVal, 
                            onChanged: (v) => setState(() => _alternativeGroupVal = v!),
                            activeColor: AppColors.primaryGreen,
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          Text("Search Other shops", style: GoogleFonts.inter(fontSize: 12, color: Colors.black87)),
                        ],
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Cost Breakdown
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)), // Using grey styling from HTML
                  child: Column(
                    children: [
                      _buildCostRow("Total Amount", "₹ 327", isTotal: false),
                      const SizedBox(height: 8),
                      _buildCostRow("Delivery fee", "₹ 40", isTotal: false, isSmall: true),
                      const SizedBox(height: 8),
                      _buildCostRow("Service Fee", "₹ 20", isTotal: false, isSmall: true),
                      Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Divider(height: 1, color: Colors.grey.shade300)),
                      _buildCostRow("Total Pay", "₹ 387", isTotal: true),
                    ],
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Payment Method
                Text("PAYMENT METHOD", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey.shade500, letterSpacing: 1)),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(color: Colors.green.shade100, borderRadius: BorderRadius.circular(8)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(children: [const Icon(Icons.payments_outlined, size: 20, color: Colors.green), const SizedBox(width: 8), Text("UPI", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.green.shade900))]),
                      const Icon(Icons.check_circle, size: 20, color: Colors.green),
                    ],
                  ),
                ),
                 const SizedBox(height: 8),
                 Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.grey.shade300)),
                  child: Row(
                    children: [
                      const Icon(Icons.local_atm, size: 20, color: Colors.grey),
                      const SizedBox(width: 8),
                      Text("Cash on Delivery", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.grey)),
                    ],
                  ),
                ),
                
                const SizedBox(height: 16),
                Text("Review items carefully before approving. Prices may vary slightly based on store availability.", textAlign: TextAlign.center, style: GoogleFonts.inter(fontSize: 10, color: Colors.grey.shade500)),
              ],
            ),
          ),
          
          // Fixed Bottom
          Positioned(
            left: 0, right: 0, bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, -5))],
              ),
              child: SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                     // Approve logic -> Go to Record Payment
                     // ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Quotation Approved!")));
                     Navigator.push(context, MaterialPageRoute(builder: (_) => const RecordPaymentScreen()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade400, // Matching prompt's primary style (Salmon/Reddish)
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 4,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Approve Quotation", style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(width: 8),
                      const Icon(Icons.check, size: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvailableItem(String name, String qty, String price) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               Text(name, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black87)),
               Text(qty, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey.shade500)),
             ],
          ),
          Text(price, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black87)),
        ],
      ),
    );
  }
  
  Widget _buildDivider() => Divider(height: 1, color: Colors.grey.shade100);

  Widget _buildCostRow(String label, String amount, {required bool isTotal, bool isSmall = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: GoogleFonts.inter(fontSize: isTotal ? 16 : (isSmall ? 12 : 14), fontWeight: isTotal ? FontWeight.bold : FontWeight.normal, color: isTotal ? Colors.black87 : Colors.grey.shade600)),
        Text(amount, style: GoogleFonts.inter(fontSize: isTotal ? 18 : (isSmall ? 12 : 14), fontWeight: isTotal ? FontWeight.bold : FontWeight.w500, color: isTotal ? Colors.red.shade400 : Colors.black87)),
      ],
    );
  }
}
