import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../shop/presentation/screens/dashboard_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../orders/presentation/bloc/order_bloc.dart';
import '../../../orders/presentation/bloc/order_event.dart'; // Added missing Import
import '../../../orders/presentation/bloc/order_state.dart'; // Added missing Import
import 'order_confirmation_screen.dart';
import 'my_address_screen.dart';

class ReviewOrderScreen extends StatefulWidget {
  const ReviewOrderScreen({super.key});

  @override
  State<ReviewOrderScreen> createState() => _ReviewOrderScreenState();
}

class _ReviewOrderScreenState extends State<ReviewOrderScreen> {
  int _selectedDateIndex = 0;
  int _selectedTimeIndex = 1;

  final List<Map<String, String>> _dates = [
    {"day": "Fri", "date": "20"},
    {"day": "Sat", "date": "21"},
    {"day": "Sun", "date": "22"},
    {"day": "Mon", "date": "23"},
    {"day": "Tue", "date": "24"},
  ];

  final List<String> _times = [
    "08:00 AM - 10:00 AM",
    "10:00 AM - 12:00 PM",
    "02:00 PM - 04:00 PM",
    "04:00 PM - 06:00 PM",
  ];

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
        title: Text("Review Order", style: GoogleFonts.workSans(fontWeight: FontWeight.bold, fontSize: 20, color: AppColors.textMain)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Selected Shop
            _buildSectionTitle("Selected Shop"),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade100)),
              child: Row(
                children: [
                  Container(
                    width: 56, height: 56,
                    decoration: BoxDecoration(color: Colors.orange.shade100, borderRadius: BorderRadius.circular(12)),
                    child: Icon(Icons.storefront, color: Colors.orange.shade800, size: 28),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Fresh Valley Market", style: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                      Text("Groceries & Supplies", style: GoogleFonts.workSans(fontSize: 14, color: Colors.grey)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // Delivery Address
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSectionTitle("Delivery Address"),
              ],
            ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade100)),
              child: Row(
                children: [
                   Container(
                    width: 48, height: 48,
                    decoration: BoxDecoration(color: AppColors.primaryGreen.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.location_on, color: AppColors.primaryGreen),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Home", style: GoogleFonts.workSans(fontWeight: FontWeight.bold, color: AppColors.textMain)),
                        Text("123 Green Street, Springfield", style: GoogleFonts.workSans(fontSize: 14, color: Colors.grey), maxLines: 1, overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const MyAddressScreen()));
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: AppColors.primaryGreen.withOpacity(0.1),
                      foregroundColor: Colors.green.shade800,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Text("Change", style: GoogleFonts.workSans(fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Schedule Delivery
            _buildSectionTitle("Schedule Delivery"),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Select Date", style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.grey)),
                Text("October 2023", style: GoogleFonts.workSans(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.primaryGreen)),
              ],
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none,
              child: Row(
                children: _dates.asMap().entries.map((entry) {
                  int idx = entry.key;
                  Map<String, String> date = entry.value;
                  bool isSelected = idx == _selectedDateIndex;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedDateIndex = idx),
                    child: Container(
                      margin: const EdgeInsets.only(right: 12),
                      width: 72,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primaryGreen : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: isSelected ? null : Border.all(color: Colors.grey.shade100),
                        boxShadow: isSelected ? [BoxShadow(color: AppColors.primaryGreen.withOpacity(0.4), blurRadius: 8, offset: const Offset(0, 4))] : null,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(date['day']!, style: GoogleFonts.workSans(fontSize: 12, fontWeight: FontWeight.w600, color: isSelected ? Colors.black87 : Colors.grey)),
                          const SizedBox(height: 4),
                          Text(date['date']!, style: GoogleFonts.workSans(fontSize: 20, fontWeight: FontWeight.bold, color: isSelected ? Colors.black : AppColors.textMain)),
                          if (isSelected) ...[
                            const SizedBox(height: 4),
                            Container(width: 4, height: 4, decoration: const BoxDecoration(color: Colors.black45, shape: BoxShape.circle)),
                          ]
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            
             const SizedBox(height: 16),
             Text("Select Time", style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.grey)),
             const SizedBox(height: 12),
             GridView.builder(
               shrinkWrap: true,
               physics: const NeverScrollableScrollPhysics(),
               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 3, crossAxisSpacing: 12, mainAxisSpacing: 12),
               itemCount: _times.length,
               itemBuilder: (context, index) {
                 bool isSelected = index == _selectedTimeIndex;
                 return GestureDetector(
                   onTap: () => setState(() => _selectedTimeIndex = index),
                   child: Container(
                     alignment: Alignment.center,
                     decoration: BoxDecoration(
                        color: isSelected ? AppColors.primaryGreen : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                         border: isSelected ? null : Border.all(color: Colors.grey.shade100),
                        boxShadow: isSelected ? [BoxShadow(color: AppColors.primaryGreen.withOpacity(0.2), blurRadius: 8, offset: const Offset(0, 4))] : null,
                     ),
                     child: Text(_times[index], style: GoogleFonts.workSans(fontSize: 13, fontWeight: isSelected ? FontWeight.bold : FontWeight.w500, color: isSelected ? Colors.black : AppColors.textMain)),
                   ),
                 );
               },
             ),
             
             const SizedBox(height: 24),
             
             // Order Summary
             _buildSectionTitle("Order Summary"),
             const SizedBox(height: 8),
             Container(
               decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade100)),
               child: Column(
                 children: [
                   _buildSummaryItem("Organic Spinach", "2 Bunches", "https://lh3.googleusercontent.com/aida-public/AB6AXuDpC5xU9dY1weaHv7-qD95GCs7dNf_WARoa7z0oC7OOU0oKwIZLUkyIqGMbP8wmu7mk-AjwLOnHXiZuCBc1Ggx6og-31L1RWWG3Ac0CYsgjo-WklhVoA25rpwN7MusUldQo4wRPuIa8WLCaFBIwsPXgNvi0lJeEvy2QjbXfMoMD-CKtQmpKtsqDdA9-QuwcsiegwPwfqAj2vyhUaC68D1OevZzF_61zkXiJmr3W_FolMhcRifJeQSRnCG9dw_bVWQlie9zWdzipeeU"),
                   Divider(height: 1, color: Colors.grey.shade100),
                   _buildSummaryItem("Hass Avocados", "3 Units", "https://lh3.googleusercontent.com/aida-public/AB6AXuB2EhlyHPiDLSd5ZKcoChDjNQEVX-RWtzGU1U4XulH-1B36UPeSVmddcpczdlDAW3q5CSUXm2YLAmY_rZfnjb3aAiWV_-k2MfGsbnP0FuN_RXRFvXWp0LjNDFq1--kMTEwXfRDCF1ateTnIQvlC4fnuP_b23s0xQI-hYck_RCbNHW-JLCVb02_Uewqpbrt-ALA8N2L1zRBMgE_ZRkczfYPFHg0j_JLSQgqLEMZrtchecuiLmYrkwUjYuVJtB5TJyVN4J7nVqv0BJls"),
                   Divider(height: 1, color: Colors.grey.shade100),
                   _buildSummaryItem("Organic Milk", "1 Carton (1L)", "https://lh3.googleusercontent.com/aida-public/AB6AXuALic-2y9dUk1B-1uKpHqr0HIulg84hsX-lnFASY5CShLv5sSiC8gglq87eZcqkBTI_sv4ATGqmBufSHyDwkzp35VE7_xMoeB-xSRyorD6PqN3TQRB670JTiJ1h6kMcqsQAPGczXtbtBRlrxKQgtMXFwYwk23YNAwbKUNyDKOuebSIB_AWK1WQuRYlozTZvxXsMFFFldm8vh4J-FcJT3-xMrvm0gJyCHXIrynNVVOeXeVONiBo4SeCu7McnxEZdSjZiTCwGrtca9_k"),
                 ],
               ),
             ),
             
             const SizedBox(height: 32),
             
             // Confirm Order Button
             SizedBox(
               width: double.infinity,
               height: 56,
               child: BlocListener<OrderBloc, OrderState>(
                 listener: (context, state) {
                   if (state is OrderPlacedSuccess) {
                     Navigator.pushAndRemoveUntil(
                       context, 
                       MaterialPageRoute(builder: (_) => const OrderConfirmationScreen()),
                       (route) => false
                     );
                   } else if (state is OrderError) {
                     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
                   }
                 },
                 child: ElevatedButton(
                   onPressed: () {
                     final selectedDate = "${_dates[_selectedDateIndex]['day']} ${_dates[_selectedDateIndex]['date']}"; 
                     final selectedTime = _times[_selectedTimeIndex];
                     context.read<OrderBloc>().add(PlaceOrder(const [], date: selectedDate, time: selectedTime));
                   },
                   style: ElevatedButton.styleFrom(
                     backgroundColor: AppColors.primaryGreen,
                     foregroundColor: Colors.white,
                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                     elevation: 4,
                     shadowColor: AppColors.primaryGreen.withOpacity(0.4),
                   ),
                   child: Text("Confirm Order", style: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.bold)),
                 ),
               ),
             ),
          ],
        ),
      ),

    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(title, style: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textMain)),
    );
  }

  Widget _buildSummaryItem(String title, String subtitle, String imageUrl) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 64, height: 64,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: Colors.grey.shade100, image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.workSans(fontWeight: FontWeight.bold, color: AppColors.textMain)),
                Text(subtitle, style: GoogleFonts.workSans(fontSize: 14, color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
