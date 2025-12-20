import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import 'schedule_meat_delivery_screen.dart';
import 'meat_cart_screen.dart';

class MeatOrderDetailsScreen extends StatefulWidget {
  const MeatOrderDetailsScreen({super.key});

  @override
  State<MeatOrderDetailsScreen> createState() => _MeatOrderDetailsScreenState();
}

class _MeatOrderDetailsScreenState extends State<MeatOrderDetailsScreen> {
  String _selectedQuantity = "1 Kg";
  String _skinPreference = "With Skin";
  String _orderType = "Order Now";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundLight,
        elevation: 0,
        centerTitle: false,
        leading: Container(
          margin: const EdgeInsets.only(left: 16),
          decoration: BoxDecoration(color: AppColors.primaryRed, shape: BoxShape.circle),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: Text("Meat Order Details", style: GoogleFonts.workSans(fontWeight: FontWeight.w600, fontSize: 17, color: AppColors.textMain)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Select Quantity
            const SizedBox(height: 24),
            Text("Select Quantity", style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey.shade600)),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4, offset: const Offset(0, 2))],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(_selectedQuantity, style: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textMain)),
                  Icon(Icons.expand_more, color: Colors.grey.shade400),
                ],
              ),
            ),

            // Skin Preference
            const SizedBox(height: 32),
            Text("Skin Preference", style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey.shade600)),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildRadioOption("With Skin", _skinPreference == "With Skin", (value) {
                  setState(() => _skinPreference = "With Skin");
                }),
                const SizedBox(width: 24),
                _buildRadioOption("Without Skin", _skinPreference == "Without Skin", (value) {
                  setState(() => _skinPreference = "Without Skin");
                }),
              ],
            ),

            // Divider
            const SizedBox(height: 32),
            Container(height: 1, color: Colors.grey.shade200),
            const SizedBox(height: 32),

            // Select Details
            Text("Select Details", style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey.shade600)),
            const SizedBox(height: 20),
            _buildRadioOption("Order Now", _orderType == "Order Now", (value) {
              setState(() => _orderType = "Order Now");
            }),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () {
                setState(() => _orderType = "Make Schedule");
                Navigator.push(context, MaterialPageRoute(builder: (_) => const ScheduleMeatDeliveryScreen()));
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: _orderType == "Make Schedule" ? AppColors.primaryRed : Colors.grey.shade200),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4, offset: const Offset(0, 2))],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Make Schedule", style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.w500, color: _orderType == "Make Schedule" ? AppColors.primaryRed : Colors.grey.shade600)),
                    Icon(Icons.schedule, color: _orderType == "Make Schedule" ? AppColors.primaryRed : Colors.grey.shade400),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.backgroundLight.withOpacity(0.95),
          border: Border(top: BorderSide(color: Colors.grey.shade100)),
        ),
        child: SizedBox(
          height: 56,
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const MeatCartScreen()));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryRed,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 4,
              shadowColor: AppColors.primaryRed.withOpacity(0.3),
            ),
            child: Text("Place the Order", style: GoogleFonts.workSans(fontSize: 15, fontWeight: FontWeight.w600)),
          ),
        ),
      ),
    );
  }

  Widget _buildRadioOption(String title, bool isSelected, Function(bool) onChanged) {
    return GestureDetector(
      onTap: () => onChanged(true),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: isSelected ? AppColors.primaryRed : Colors.grey.shade300, width: 2),
              color: isSelected ? AppColors.primaryRed : Colors.transparent,
            ),
            child: isSelected ? const Center(child: Icon(Icons.circle, color: Colors.white, size: 8)) : null,
          ),
          const SizedBox(width: 12),
          Text(title, style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.w600, color: isSelected ? AppColors.textMain : AppColors.textMain)),
        ],
      ),
    );
  }
}