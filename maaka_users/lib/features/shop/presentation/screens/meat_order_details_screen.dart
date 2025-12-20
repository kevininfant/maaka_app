import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../cart/presentation/screens/order_confirmation_screen.dart';
import '../../../cart/presentation/screens/meat_cart_screen.dart';

class MeatOrderDetailsScreen extends StatefulWidget {
  final Map<String, String> product;
  const MeatOrderDetailsScreen({super.key, required this.product});

  @override
  State<MeatOrderDetailsScreen> createState() => _MeatOrderDetailsScreenState();
}

class _MeatOrderDetailsScreenState extends State<MeatOrderDetailsScreen> {
  String _quantity = "1 Kg";
  String _skinPref = "With Skin";
  bool _isScheduled = false; // "Order Now" vs "Schedule Order"
  String _scheduledTime = "Today, 09:40 AM"; // Mock default

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            // Status Bar simulator
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("10:30", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  Row(
                    children: [
                      const Icon(Icons.signal_cellular_alt, size: 14),
                      const SizedBox(width: 4),
                      const Icon(Icons.wifi, size: 14),
                      const SizedBox(width: 4),
                      const Icon(Icons.battery_full, size: 14),
                    ],
                  )
                ],
              ),
            ),
            
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40, height: 40,
                      decoration: BoxDecoration(color: AppColors.primaryRed, shape: BoxShape.circle, boxShadow: [BoxShadow(color: AppColors.primaryRed.withOpacity(0.2), blurRadius: 4)]),
                      child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text("Meat Order Details", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                ],
              ),
            ),

            // Main Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product Info Card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey.shade200),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2))],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 80, height: 80,
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(12)),
                            child: Image.network(widget.product['image']!, fit: BoxFit.contain),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(widget.product['name']!, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                                const SizedBox(height: 4),
                                Text("Maaka Meat Shop, Nesapakkam", style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey)),
                                const SizedBox(height: 8),
                                Text("\$24.00", style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primaryRed)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    // Select Quantity
                    Text("Select Quantity", style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textMain)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.white, borderRadius: BorderRadius.circular(16), 
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(_quantity, style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w500)),
                          const Icon(Icons.expand_more, color: Colors.grey),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 24),

                    // Skin Preference
                    Text("Skin Preference", style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textMain)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _buildRadioOption("With Skin", _skinPref, (val) => setState(() => _skinPref = val)),
                        const SizedBox(width: 24),
                         _buildRadioOption("Without Skin", _skinPref, (val) => setState(() => _skinPref = val)),
                      ],
                    ),
                    
                    const SizedBox(height: 24),
                    const Divider(height: 1),
                    const SizedBox(height: 24),
                    
                    // Select Details
                    Text("Select Details", style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textMain)),
                    const SizedBox(height: 12),
                    
                    // Order Now / Schedule Radio
                    _buildRadioRow("Order Now", !_isScheduled, () => setState(() => _isScheduled = false)),
                    const SizedBox(height: 12),
                    _buildRadioRow("Schedule Order", _isScheduled, () => setState(() => _isScheduled = true)),
                    
                    if (_isScheduled) ...[
                      const SizedBox(height: 16),
                      GestureDetector(
                        onTap: () => _showScheduleModal(context),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            color: Colors.white, 
                            borderRadius: BorderRadius.circular(12), 
                            border: Border.all(color: AppColors.primaryRed),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Make Schedule", style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.primaryRed)),
                              const SizedBox(width: 8),
                              Icon(Icons.schedule, color: AppColors.primaryRed, size: 20),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Delivery Summary
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.primaryRed.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.primaryRed.withOpacity(0.2)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("DELIVERY TIME", style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 0.5)),
                                const SizedBox(height: 4),
                                Text(_scheduledTime, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primaryRed)),
                              ],
                            ),
                            Icon(Icons.edit_calendar, color: AppColors.primaryRed, size: 22),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            
            // Footer with Total Amount
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -4))],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Total Amount", style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey)),
                      Text("\$24.00", style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                         Navigator.push(context, MaterialPageRoute(builder: (_) => const MeatCartScreen()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryRed,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        elevation: 4,
                        shadowColor: AppColors.primaryRed.withOpacity(0.4),
                      ),
                      child: Text("Place the Order", style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRadioOption(String value, String groupValue, Function(String) onChanged) {
    bool isSelected = value == groupValue;
    return GestureDetector(
      onTap: () => onChanged(value),
      child: Row(
        children: [
          Container(
             width: 20, height: 20,
             padding: const EdgeInsets.all(2),
             decoration: BoxDecoration(
               shape: BoxShape.circle,
               border: Border.all(color: isSelected ? AppColors.primaryRed : Colors.grey.shade300, width: 2),
             ),
             child: isSelected ? Container(decoration: BoxDecoration(color: AppColors.primaryRed, shape: BoxShape.circle)) : null,
          ),
          const SizedBox(width: 8),
          Text(value, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textMain)),
        ],
      ),
    );
  }

  Widget _buildRadioRow(String label, bool isSelected, VoidCallback onTap) {
      return GestureDetector(
        onTap: onTap,
        child: Row(
          children: [
            Container(
               width: 20, height: 20,
               padding: const EdgeInsets.all(2),
               decoration: BoxDecoration(
                 shape: BoxShape.circle,
                 border: Border.all(color: isSelected ? AppColors.primaryRed : Colors.grey.shade300, width: 2),
               ),
               child: isSelected ? Container(decoration: BoxDecoration(color: AppColors.primaryRed, shape: BoxShape.circle)) : null,
            ),
            const SizedBox(width: 12),
            Text(label, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textMain)),
          ],
        ),
      );
  }
  
  void _showScheduleModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Text("Schedule Date and Time", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textMain)),
               const SizedBox(height: 8),
               Text("Select the schedule date and time for your order can be delivered", style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey.shade500)),
               const SizedBox(height: 24),
               
               // Date List (Mock)
               SingleChildScrollView(
                 scrollDirection: Axis.horizontal,
                 child: Row(
                   children: [
                     _buildDateItem("Today", "15", true),
                     _buildDateItem("Tue", "16", false),
                     _buildDateItem("Wed", "17", false),
                     _buildDateItem("Thu", "18", false),
                     _buildDateItem("Fri", "19", false),
                     const SizedBox(width: 12),
                     Container(
                       padding: const EdgeInsets.all(8),
                       decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle,  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4)]),
                       child: const Icon(Icons.chevron_right, size: 16),
                     ),
                   ],
                 ),
               ),
               
               const SizedBox(height: 24),
               
               // Time Picker Mock w/ Gradient
               SizedBox(
                 height: 180,
                 child: Stack(
                   children: [
                      Center(
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            color: AppColors.primaryRed.withOpacity(0.05),
                            border: Border.symmetric(horizontal: BorderSide(color: AppColors.primaryRed.withOpacity(0.2))),
                          ),
                        ),
                      ),
                      
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildScrollColumn(["8", "9", "10", "11"], 1),
                          const Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text(":", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
                          _buildScrollColumn(["39", "40", "41", "42"], 1),
                          const SizedBox(width: 16),
                          _buildScrollColumn(["AM", "PM"], 0, highlight: false),
                        ],
                      ),
                      
                      // Gradient Masks
                      Positioned(
                        top: 0, left: 0, right: 0, height: 60,
                        child: Container(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.white, Colors.white.withOpacity(0)]))),
                      ),
                      Positioned(
                        bottom: 0, left: 0, right: 0, height: 60,
                        child: Container(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.topCenter, colors: [Colors.white, Colors.white.withOpacity(0)]))),
                      ),
                   ],
                 ),
               ),
               
               const SizedBox(height: 24),
               Row(
                 children: [
                   Expanded(
                     child: TextButton(
                       onPressed: () => Navigator.pop(context),
                       style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16), backgroundColor: Colors.transparent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Colors.grey.shade300))),
                       child: Text("Cancel", style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textMain)),
                     ),
                   ),
                   const SizedBox(width: 16),
                   Expanded(
                     child: ElevatedButton(
                       onPressed: () { 
                         setState(() {
                           _scheduledTime = "Today, 09:40 AM";
                           _isScheduled = true;
                         });
                         Navigator.pop(context); 
                       },
                       style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryRed, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), elevation: 4, shadowColor: AppColors.primaryRed.withOpacity(0.4)),
                       child: Text("Confirm", style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
                     ),
                   ),
                 ],
               ),
               const SizedBox(height: 20),
            ],
          ),
        );
      }
    );
  }
  
  Widget _buildDateItem(String day, String date, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      width: 60, height: 75,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primaryRed : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: isSelected ? null : Border.all(color: Colors.grey.shade200),
        boxShadow: isSelected ? [BoxShadow(color: AppColors.primaryRed.withOpacity(0.4), blurRadius: 8, offset: const Offset(0, 4))] : [],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(day, style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w500, color: isSelected ? Colors.white.withOpacity(0.9) : Colors.grey)),
          const SizedBox(height: 4),
          Text(date, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: isSelected ? Colors.white : AppColors.textMain)),
        ],
      ),
    );
  }
  
  Widget _buildScrollColumn(List<String> items, int selectedIndex, {bool highlight = true}) {
    return SizedBox(
      width: 40,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: items.asMap().entries.map((entry) {
          int idx = entry.key;
          String text = entry.value;
          bool isSelected = idx == selectedIndex;
          double scale = isSelected ? 1.2 : 1.0;
          return Padding(
             padding: const EdgeInsets.symmetric(vertical: 8),
             child: Transform.scale(
               scale: scale,
               child: Text(
                 text, 
                 style: GoogleFonts.poppins(
                   fontSize: 18, 
                   fontWeight: FontWeight.bold,
                   color: isSelected && highlight ? AppColors.primaryRed : Colors.grey.shade300
                 )
               ),
             ),
          );
        }).toList(),
      ),
    );
  }
}
