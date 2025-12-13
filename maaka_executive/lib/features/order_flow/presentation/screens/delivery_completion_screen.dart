import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../bloc/order_bloc.dart';
import '../bloc/order_state.dart';
import '../../../../core/constants/app_colors.dart';

class DeliveryCompletionScreen extends StatelessWidget {
  const DeliveryCompletionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderBloc, OrderState>(
      builder: (context, state) {
        // Even if loading, we might want to show structure, but sticking to logic:
        // Mocking done state if basic build for UI dev
        return Scaffold(
          backgroundColor: const Color(0xFFF3F4F6), // background-light
          body: SafeArea(
            bottom: false,
            child: Stack(
              children: [
                // Map Background (faded)
                 Positioned.fill(
                   child: IgnorePointer(
                     child: Opacity(
                       opacity: 0.1,
                       child: Image.network(
                         'https://maps.googleapis.com/maps/api/staticmap?center=12.9716,77.5946&zoom=14&size=400x800&sensor=false&key=YOUR_API_KEY',
                         fit: BoxFit.cover,
                         errorBuilder: (c, o, s) => Container(color: Colors.grey),
                       ),
                     ),
                   ),
                 ),

                 CustomScrollView(
                   slivers: [
                     SliverFillRemaining(
                       hasScrollBody: false,
                       child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                            child: _buildHeader(),
                          ),
                          
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24.0),
                            child: _buildEarningsCard(),
                          ),
                          
                          const Spacer(),
      
                          // Success Card
                          Container(
                            margin: const EdgeInsets.fromLTRB(24, 0, 24, 40),
                            padding: const EdgeInsets.all(32),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(24),
                              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 4))],
                              border: Border.all(color: Colors.grey.shade100)
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                 // Celebration Icon
                                 Stack(
                                   alignment: Alignment.center,
                                   children: [
                                     Container(
                                       width: 80, height: 80,
                                       decoration: BoxDecoration(
                                         color: AppColors.salmonRed.withOpacity(0.1),
                                         shape: BoxShape.circle
                                       ),
                                     ),
                                     const Icon(Icons.celebration_rounded, size: 40, color: AppColors.salmonRed),
                                     Positioned(top: 8, right: 12, child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: Colors.yellow, shape: BoxShape.circle))),
                                     Positioned(bottom: 12, left: 8, child: Container(width: 6, height: 6, decoration: const BoxDecoration(color: Colors.blue, shape: BoxShape.circle))),
                                   ],
                                 ),
                                 const SizedBox(height: 24),
                                 
                                 Text("Great job!", style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.blackprimaryapp)),
                                 const SizedBox(height: 8),
                                 Text(
                                   "This order has been delivered successfully. The payment has been added to your wallet.",
                                   textAlign: TextAlign.center,
                                   style: GoogleFonts.outfit(color: Colors.grey, height: 1.5),
                                 ),
                                 const SizedBox(height: 32),
                                 
                                 // Earnings Box
                                 Container(
                                   width: double.infinity,
                                   padding: const EdgeInsets.all(16),
                                   decoration: BoxDecoration(
                                     color: const Color(0xFFF9FAFB),
                                     borderRadius: BorderRadius.circular(12),
                                     border: Border.all(color: Colors.grey.shade100)
                                   ),
                                   child: Column(
                                     children: [
                                       Text("EARNINGS FROM THIS ORDER", style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5, color: Colors.grey)),
                                       const SizedBox(height: 4),
                                       Text("+ ₹150", style: GoogleFonts.outfit(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.green)),
                                     ],
                                   ),
                                 ),
                                 
                                 const SizedBox(height: 24),
                                 
                                 SizedBox(
                                   width: double.infinity,
                                   child: ElevatedButton(
                                     onPressed: () {
                                        Navigator.popUntil(context, ModalRoute.withName('/dashboard'));
                                     },
                                     style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.salmonRed,
                                        padding: const EdgeInsets.symmetric(vertical: 16),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                        elevation: 5,
                                        shadowColor: AppColors.salmonRed.withOpacity(0.3)
                                     ),
                                     child: Row(
                                       mainAxisAlignment: MainAxisAlignment.center,
                                       children: [
                                         Text("Go to Dashboard", style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                                         const SizedBox(width: 8),
                                         const Icon(Icons.arrow_forward, size: 16, color: Colors.white)
                                       ],
                                     ),
                                   ),
                                 ),
                                 
                                 const SizedBox(height: 12),
                                 
                                 TextButton(
                                   onPressed: () {}, 
                                   child: Text("View My Savings", style: GoogleFonts.outfit(color: Colors.grey, fontWeight: FontWeight.w500))
                                 )
                              ],
                            ),
                          ),
                          
                          const Spacer(),
                        ],
                       ),
                     )
                   ],
                 )
              ],
            ),
          ),
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey.shade200))
            ),
            padding: const EdgeInsets.only(bottom: 20), // Compensate structure
            child: BottomNavigationBar(
              currentIndex: 1, // History/Orders usually
              elevation: 0,
              backgroundColor: Colors.white,
              selectedItemColor: AppColors.salmonRed,
              unselectedItemColor: Colors.grey,
              type: BottomNavigationBarType.fixed,
              selectedLabelStyle: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.w500),
              unselectedLabelStyle: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.w500),
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: "Home"),
                BottomNavigationBarItem(icon: Icon(Icons.history_rounded), label: "History"),
                BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet_rounded), label: "Wallet"),
                BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: "Profile"),
              ],
            ),
          ),
        );
      },
    );
  }
  
  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 40, height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey.shade200,
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4)]
              ),
              child: const ClipOval(child: Icon(Icons.person, color: Colors.grey)), // Placeholder for avatar
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Arjun Kumar", style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14)),
                Row(
                  children: [
                    Container(width: 8, height: 8, decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle)),
                    const SizedBox(width: 4),
                    Text("Online", style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
                  ],
                )
              ],
            )
          ],
        ),
        
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey.shade200)
          ),
          child: Row(
            children: [
              Text("Availability", style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
              const SizedBox(width: 8),
              Container(
                 width: 32, height: 16,
                 decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(8)),
                 child: Align(alignment: Alignment.centerRight, child: Container(margin: const EdgeInsets.all(2), width: 12, height: 12, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle))),
              )
            ],
          ),
        )
      ],
    );
  }

  Widget _buildEarningsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)] 
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Today's Earnings", style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(color: AppColors.salmonRed.withOpacity(0.1), borderRadius: BorderRadius.circular(4)),
                child: Text("Live", style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.salmonRed)),
              )
            ],
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text("₹450", style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.bold)),
              Text(" / ₹1200 Goal", style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 12),
          Stack(
            children: [
              Container(height: 6, width: double.infinity, decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(3))),
              FractionallySizedBox(widthFactor: 0.37, child: Container(height: 6, decoration: BoxDecoration(color: AppColors.salmonRed, borderRadius: BorderRadius.circular(3)))),
            ],
          ),
          const SizedBox(height: 8),
          Align(alignment: Alignment.centerRight, child: Text("5 orders completed", style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)))
        ],
      ),
    );
  }
}
