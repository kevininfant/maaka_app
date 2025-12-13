import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../bloc/order_bloc.dart';
import '../bloc/order_event.dart';
import '../bloc/order_state.dart';
import '../../data/models/order_detail_model.dart';
import '../../../../core/constants/app_colors.dart';
import 'quotation_approved_screen.dart';

class QuotationSummaryScreen extends StatefulWidget {
  final OrderDetailModel order;
  const QuotationSummaryScreen({super.key, required this.order});

  @override
  State<QuotationSummaryScreen> createState() => _QuotationSummaryScreenState();
}

class _QuotationSummaryScreenState extends State<QuotationSummaryScreen> {
  // Map to hold prices
  late Map<String, double> prices;
  // Map to hold availability status
  late Map<String, bool> availability;

  @override
  void initState() {
    super.initState();
    prices = {
      for (var item in widget.order.items) item.itemName: item.price
    };
    availability = {
      for (var item in widget.order.items) item.itemName: item.isAvailable
    };
  }

  double get total {
    double sum = 0;
    prices.forEach((key, value) {
      if (availability[key] == true) {
        sum += value;
      }
    });
    return sum;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrderBloc, OrderState>(
      listener: (context, state) {
        if (state is OrderApprovedState) {
          Navigator.push(
            context,
            MaterialPageRoute(
               builder: (_) => BlocProvider.value(
                 value: context.read<OrderBloc>(),
                 child: const QuotationApprovedScreen(),
               )
            ),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: const Color(0xFFF8F9FA),
          appBar: AppBar(
            backgroundColor: const Color(0xFFF8F9FA),
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () => Navigator.pop(context),
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Quotation Summary", style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.blackprimaryapp)),
                Text("Order ID: #${widget.order.orderId}", style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
              ],
            ),
            actions: [
              IconButton(icon: const Icon(Icons.more_vert, color: Colors.grey), onPressed: () {})
            ],
          ),
          body: Column(
            children: [
              // Header Row
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("ITEMS", style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold)),
                    Text("ENTER AMOUNT", style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    ...widget.order.items.map((item) {
                       final isAvailable = availability[item.itemName] ?? true;
                       return Container(
                         margin: const EdgeInsets.only(bottom: 16),
                         padding: const EdgeInsets.all(16),
                         decoration: BoxDecoration(
                           color: Colors.white,
                           borderRadius: BorderRadius.circular(16),
                           border: Border.all(color: Colors.grey.shade200),
                           boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4, offset: const Offset(0, 2))]
                         ),
                         child: Column(
                           crossAxisAlignment: CrossAxisAlignment.start,
                           children: [
                             Row(
                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                               crossAxisAlignment: CrossAxisAlignment.start,
                               children: [
                                 Expanded(
                                   child: Column(
                                     crossAxisAlignment: CrossAxisAlignment.start,
                                     children: [
                                       Text(
                                         item.itemName, 
                                         style: GoogleFonts.outfit(
                                           fontWeight: FontWeight.bold, 
                                           fontSize: 16,
                                           color: isAvailable ? AppColors.blackprimaryapp : Colors.grey,
                                           decoration: isAvailable ? null : TextDecoration.lineThrough
                                         )
                                       ),
                                       const SizedBox(height: 4),
                                       Text("Brand: ${item.brand}", style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
                                     ],
                                   ),
                                 ),
                                 if (isAvailable)
                                   Text("₹ ${prices[item.itemName]?.toInt()}", style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.salmonRed))
                                 else 
                                   Text("₹ ${prices[item.itemName]?.toInt()}", style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.grey, decoration: TextDecoration.lineThrough))
                               ],
                             ),
                             const SizedBox(height: 12),
                             InkWell(
                               onTap: () {
                                 setState(() {
                                   availability[item.itemName] = !isAvailable;
                                 });
                               },
                               child: Row(
                                 mainAxisSize: MainAxisSize.min,
                                 children: [
                                   Icon(
                                     isAvailable ? Icons.radio_button_unchecked : Icons.check_circle, 
                                     size: 20, 
                                     color: isAvailable ? Colors.grey.shade400 : AppColors.salmonRed
                                   ),
                                   const SizedBox(width: 8),
                                   Text(
                                     "Not Available", 
                                     style: GoogleFonts.outfit(
                                       fontSize: 14, 
                                       color: isAvailable ? Colors.grey : AppColors.salmonRed, 
                                       fontWeight: isAvailable ? FontWeight.normal : FontWeight.w500
                                     )
                                   )
                                 ],
                               ),
                             )
                           ],
                         ),
                       );
                    }),
                    
                    const SizedBox(height: 16),
                    // Dashed Divider simulation
                    CustomPaint(
                      size: const Size(double.infinity, 1),
                      painter: _DashedLinePainter(),
                    ),
                    const SizedBox(height: 16),
                    
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Total Price", style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.blackprimaryapp)),
                        Text("₹ ${total.toInt()}", style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.blackprimaryapp)),
                      ],
                    ),
                    const SizedBox(height: 100), // Spacing for floating button
                  ],
                ),
              ),
            ],
          ),
          bottomSheet: Container(
            padding: const EdgeInsets.all(16),
             decoration: BoxDecoration(
               gradient: LinearGradient(
                 begin: Alignment.topCenter,
                 end: Alignment.bottomCenter,
                 colors: [Colors.white.withOpacity(0), Colors.white]
               )
             ),
             child: SafeArea(
               child: ElevatedButton(
                  onPressed: () {
                    final updatedItems = widget.order.items.map((e) => e.copyWith(
                      price: prices[e.itemName],
                      isAvailable: availability[e.itemName]
                    )).toList();
                    context.read<OrderBloc>().add(SubmitQuotation(updatedItems, total));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.salmonRed,
                    minimumSize: const Size(double.infinity, 56),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 4,
                  ),
                  child: state is OrderLoading
                     ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white))
                     : Row(
                       mainAxisAlignment: MainAxisAlignment.center,
                       children: [
                         Text("Send Quotation & Request Payment", style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                         const SizedBox(width: 8),
                         const Icon(Icons.arrow_forward, color: Colors.white)
                       ],
                     ),
                ),
             ),
          ),
        );
      },
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    double dashWidth = 5, dashSpace = 3, startX = 0;
    final paint = Paint()..color = Colors.grey.shade300..strokeWidth = 1;
    while (startX < size.width) {
      canvas.drawLine(Offset(startX, 0), Offset(startX + dashWidth, 0), paint);
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
