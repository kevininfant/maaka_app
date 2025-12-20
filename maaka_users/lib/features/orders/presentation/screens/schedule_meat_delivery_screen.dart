import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';

class ScheduleMeatDeliveryScreen extends StatefulWidget {
  const ScheduleMeatDeliveryScreen({super.key});

  @override
  State<ScheduleMeatDeliveryScreen> createState() => _ScheduleMeatDeliveryScreenState();
}

class _ScheduleMeatDeliveryScreenState extends State<ScheduleMeatDeliveryScreen> {
  int _selectedDateIndex = 0;
  int _selectedHour = 9;
  int _selectedMinute = 40;
  String _selectedPeriod = "AM";

  final List<Map<String, String>> _dates = [
    {"day": "Today", "date": "15"},
    {"day": "Tue", "date": "16"},
    {"day": "Wed", "date": "17"},
    {"day": "Thu", "date": "18"},
    {"day": "Fri", "date": "19"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0.6),
      body: Stack(
        children: [
          // Background content (blurred)
          Positioned.fill(
            child: Container(
              color: AppColors.backgroundLight,
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 60, 24, 120),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(color: AppColors.primaryRed, shape: BoxShape.circle),
                          child: const Icon(Icons.arrow_back, color: Colors.white),
                        ),
                        const SizedBox(width: 12),
                        Text("Meat Order Details", style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                      ],
                    ),
                    const SizedBox(height: 32),
                    
                    // Mock content (blurred background)
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Select Quantity", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.grey.shade600)),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade200), borderRadius: BorderRadius.circular(12)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("1 Kg", style: GoogleFonts.inter(fontWeight: FontWeight.w500)),
                                Icon(Icons.expand_more, color: Colors.grey.shade400),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // Bottom sheet
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(40), topRight: Radius.circular(40)),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, -10))],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Handle
                  Container(
                    width: 48,
                    height: 6,
                    margin: const EdgeInsets.only(top: 24),
                    decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(3)),
                  ),
                  
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title and description
                        Text("Schedule Date and Time", style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                        const SizedBox(height: 8),
                        Text("Select the schedule date and time for your order. cash on delivery", style: GoogleFonts.inter(fontSize: 14, color: Colors.grey.shade600, height: 1.5)),
                        
                        const SizedBox(height: 24),
                        
                        // Date selector
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: _dates.asMap().entries.map((entry) {
                              int idx = entry.key;
                              Map<String, String> date = entry.value;
                              bool isSelected = idx == _selectedDateIndex;
                              return GestureDetector(
                                onTap: () => setState(() => _selectedDateIndex = idx),
                                child: Container(
                                  margin: const EdgeInsets.only(right: 12),
                                  width: 56,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    color: isSelected ? AppColors.primaryRed : Colors.white,
                                    borderRadius: BorderRadius.circular(16),
                                    border: isSelected ? null : Border.all(color: Colors.grey.shade100),
                                    boxShadow: isSelected ? [BoxShadow(color: AppColors.primaryRed.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))] : null,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(date['day']!, style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w500, color: isSelected ? Colors.white.withOpacity(0.8) : Colors.grey.shade600)),
                                      const SizedBox(height: 4),
                                      Text(date['date']!, style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold, color: isSelected ? Colors.white : AppColors.textMain)),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Time picker
                        Container(
                          height: 160,
                          child: Stack(
                            children: [
                              // Selection indicator
                              Positioned(
                                top: 64,
                                left: 0,
                                right: 0,
                                child: Container(
                                  height: 48,
                                  decoration: BoxDecoration(
                                    border: Border(
                                      top: BorderSide(color: Colors.grey.shade200),
                                      bottom: BorderSide(color: Colors.grey.shade200),
                                    ),
                                  ),
                                ),
                              ),
                              
                              // Time picker content
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  // Hour picker
                                  SizedBox(
                                    width: 64,
                                    child: ListWheelScrollView.useDelegate(
                                      itemExtent: 32,
                                      perspective: 0.005,
                                      diameterRatio: 1.2,
                                      physics: const FixedExtentScrollPhysics(),
                                      childDelegate: ListWheelChildBuilderDelegate(
                                        childCount: 12,
                                        builder: (context, index) {
                                          int hour = index + 1;
                                          bool isSelected = hour == _selectedHour;
                                          return Center(
                                            child: Text(
                                              hour.toString(),
                                              style: GoogleFonts.inter(
                                                fontSize: isSelected ? 24 : 18,
                                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                                color: isSelected ? AppColors.textMain : Colors.grey.shade400,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                  
                                  Text(":", style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                                  
                                  // Minute picker
                                  SizedBox(
                                    width: 64,
                                    child: ListWheelScrollView.useDelegate(
                                      itemExtent: 32,
                                      perspective: 0.005,
                                      diameterRatio: 1.2,
                                      physics: const FixedExtentScrollPhysics(),
                                      childDelegate: ListWheelChildBuilderDelegate(
                                        childCount: 60,
                                        builder: (context, index) {
                                          bool isSelected = index == _selectedMinute;
                                          return Center(
                                            child: Text(
                                              index.toString().padLeft(2, '0'),
                                              style: GoogleFonts.inter(
                                                fontSize: isSelected ? 24 : 18,
                                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                                color: isSelected ? AppColors.textMain : Colors.grey.shade400,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                  
                                  const SizedBox(width: 8),
                                  
                                  // AM/PM picker
                                  SizedBox(
                                    width: 64,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        GestureDetector(
                                          onTap: () => setState(() => _selectedPeriod = "AM"),
                                          child: Container(
                                            height: 48,
                                            alignment: Alignment.center,
                                            child: Text(
                                              "AM",
                                              style: GoogleFonts.inter(
                                                fontSize: _selectedPeriod == "AM" ? 18 : 16,
                                                fontWeight: _selectedPeriod == "AM" ? FontWeight.bold : FontWeight.normal,
                                                color: _selectedPeriod == "AM" ? AppColors.textMain : Colors.grey.shade400,
                                              ),
                                            ),
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () => setState(() => _selectedPeriod = "PM"),
                                          child: Container(
                                            height: 32,
                                            alignment: Alignment.center,
                                            child: Text(
                                              "PM",
                                              style: GoogleFonts.inter(
                                                fontSize: _selectedPeriod == "PM" ? 18 : 16,
                                                fontWeight: _selectedPeriod == "PM" ? FontWeight.bold : FontWeight.normal,
                                                color: _selectedPeriod == "PM" ? AppColors.textMain : Colors.grey.shade400,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // Action buttons
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => Navigator.pop(context),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.grey.shade600,
                                  side: BorderSide(color: Colors.grey.shade300),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                ),
                                child: Text("Cancel", style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                  Navigator.pop(context);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primaryRed,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                  elevation: 4,
                                  shadowColor: AppColors.primaryRed.withOpacity(0.3),
                                ),
                                child: Text("Confirm", style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}