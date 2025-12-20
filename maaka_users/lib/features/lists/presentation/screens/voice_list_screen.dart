import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../cart/presentation/bloc/cart_bloc.dart';
import '../../../cart/presentation/screens/cart_summary_screen.dart';

class VoiceListScreen extends StatefulWidget {
  const VoiceListScreen({super.key});

  @override
  State<VoiceListScreen> createState() => _VoiceListScreenState();
}

class _VoiceListScreenState extends State<VoiceListScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  
  // Mock transcribed items
  final List<TranscribedItem> _items = [
    TranscribedItem(name: "Red Apples", qty: "1 kg", imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuBH34i90ugljpcLLdfmH1VwCM0M9D_dz_47LKI6JATjvmmhk92fOCa0ZqxaiGoGktq0-wPG4LhItyIEEX5LZCKorOFqzv30DT2gkMJERVjiB6g3DcHerqZSXSZcy46eLqCENhFlrIKxkmnk8GV3YMj5CybftpPBeNS36pub0Qk-tkeh_frnFSqyxR-pRUfOM_e3RFafQRhaPGDfqH9FT7qHC1eiLsD4PKIAFOUD4iigfJkwCWYGE5pTf6ngE1bGx8v0ZjsInDIYEKk"),
    TranscribedItem(name: "Bananas", qty: "12 pcs", imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuBAHNzcNCjYCEOl6eQCGTzaR0SHbXzUzU7BKWAfQuO-cF2nFBIqGgREMfXbb-6I4RUxyKT7OgDWfxF0Jlnbtp0xswq7LlDnw4hf5SVC-n3tIOeS3po0JywD4MdljPm7X-mzN2_ZRSAJV1IEo6OxMn-NocDRRCzOMvhy-6ITKSpZexpiGMGeFuWCvMobR1J5ziHd97_h1gv_NSEMVnW7ZDplUqsPB4Sm5KIdoNJFSIvifWoctyzUmT0SVomsdP09nbbu9yXYaG7vnFI"),
    TranscribedItem(name: "Whole Milk", qty: "2 L", imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuC-Am8MhO3WJXKDeK5lWWCOt_HfPbkStRH0qgNKW4TmIluN9X6wjvsYMepQkKd3-DrYowBUic7cnDLUxkZmcJ7EkepvoYERBIiVdRwVU7dQebiAgEXl5CiMjbY6rAM4O2sbyWeHrDuHsPNkYazWCWBcts-2Kh1a21opfTXlouBmmlrASg2HHdjmXGcGgvAgryzs1FfQoRPe8fv5m89AMLOOUMu7p_UYlVlK7RFwJuJvwiAYkE-56w-qCWmWlsbp7G2AO_hidmWDiCY"),
    TranscribedItem(name: "Broccoli", qty: "500 g", imageUrl: "https://lh3.googleusercontent.com/aida-public/AB6AXuCGRz5ZeXKPGTAiErKs0ZQGRCtgfdEbo6xo8IYqRAtu5rERN5ysRrsd-99aNyCYLhOy0WPdULqJqQRTt0KcG55GqHEWK-KdgAcEgITxVY6CpljioZAwMy77hMSXbxgrdrZ75wBvwqHxnwuoqrFKTuuj72EYJWiLrFi2WJMg-BM5RLhp2x4UOvwEx3VYES1zoxb2CkqtI6bp2ZYIZN7v8fXqEfH9Zlo_IMUtLS-dbGeS8xttBnf-NOoQxFkSlF2YTRnuPV2g7cj7iUY"),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white, border: Border.all(color: Colors.grey.shade100)),
                    child: IconButton(icon: const Icon(Icons.arrow_back, size: 20, color: Colors.grey), onPressed: () => Navigator.pop(context)),
                  ),
                  const SizedBox(width: 12),
                  Text("Create Grocery List", style: GoogleFonts.workSans(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                ],
              ),
            ),
            
            // Location Info (Simplified from HTML for brevity)
            
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    // Transcribed Items Card
                    Expanded(
                      flex: 3,
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4)],
                        ),
                        child: Column(
                          children: [
                             Row(
                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                               children: [
                                 Text("TRANSCRIBED ITEMS", style: GoogleFonts.workSans(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey)),
                                 Container(
                                   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                   decoration: BoxDecoration(color: AppColors.primaryGreen.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                                   child: Text("${_items.length} items", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primaryGreen)),
                                 ),
                               ],
                             ),
                             const SizedBox(height: 12),
                             Expanded(
                               child: ListView.separated(
                                 itemCount: _items.length,
                                 separatorBuilder: (_, __) => const SizedBox(height: 12),
                                 itemBuilder: (context, index) => _buildItemRow(_items[index]),
                               ),
                             ),
                          ],
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    // Mic Section
                    Expanded(
                      flex: 2,
                      child: Column(
                         mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           Stack(
                             alignment: Alignment.center,
                             children: [
                               ScaleTransition(
                                 scale: Tween(begin: 1.0, end: 1.3).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut)),
                                 child: FadeTransition(
                                   opacity: Tween(begin: 0.5, end: 0.0).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut)),
                                   child: Container(width: 80, height: 80, decoration: BoxDecoration(color: AppColors.primaryGreen, shape: BoxShape.circle)),
                                 ),
                               ),
                               Container(
                                 width: 96, height: 96,
                                 decoration: BoxDecoration(color: AppColors.primaryGreen, shape: BoxShape.circle, boxShadow: [BoxShadow(color: AppColors.primaryGreen.withOpacity(0.4), blurRadius: 16, offset: const Offset(0, 4))]),
                                 child: const Icon(Icons.mic, size: 48, color: Color(0xFF052e16)),
                               ),
                             ],
                           ),
                           const SizedBox(height: 16),
                           Text("Tap to speak items", style: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.grey.shade600)),
                           const SizedBox(height: 4),
                           Text("\"Add milk, eggs, and bread\"", style: GoogleFonts.workSans(fontSize: 12, color: Colors.grey.shade400, fontStyle: FontStyle.italic)),
                           
                           const SizedBox(height: 24),
                           OutlinedButton.icon(
                             onPressed: () => Navigator.pop(context),
                             style: OutlinedButton.styleFrom(
                               padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                               side: BorderSide(color: Colors.grey.shade200),
                               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                             ),
                             icon: const Icon(Icons.keyboard, size: 18, color: Colors.grey),
                             label: Text("Switch to Text Input", style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey.shade700)),
                           ),
                         ],
                      ),
                    ),
                    
                    // Confirm Button
                    Padding(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: () {
                             // Add transcribed items to cart
                             for (var item in _items) {
                                context.read<CartBloc>().add(AddToCart({
                                  'name': item.name,
                                  'description': item.qty,
                                  'price': 2.99, // Mock price
                                  'image': item.imageUrl,
                                }));
                             }
                             ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("List Confirmed!")));
                             Navigator.push(context, MaterialPageRoute(builder: (_) => const CartSummaryScreen()));
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryGreen,
                            foregroundColor: AppColors.textMain,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            elevation: 4,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Confirm List", style: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.bold)),
                              const SizedBox(width: 8),
                              const Icon(Icons.check),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemRow(TranscribedItem item) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade100)),
      child: Row(
        children: [
          Container(
            width: 48, height: 48,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
            child: Image.network(item.imageUrl, fit: BoxFit.contain),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: GoogleFonts.workSans(fontWeight: FontWeight.bold, color: AppColors.textMain)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    InkWell(child: Icon(Icons.remove_circle, size: 16, color: Colors.grey.shade400)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(item.qty, style: GoogleFonts.workSans(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey.shade600)),
                    ),
                    InkWell(child: Icon(Icons.add_circle, size: 16, color: Colors.grey.shade400)),
                  ],
                ),
              ],
            ),
          ),
          IconButton(onPressed: (){}, icon: Icon(Icons.delete_outline, color: Colors.red.shade300)),
        ],
      ),
    );
  }
}

class TranscribedItem {
  final String name;
  final String qty;
  final String imageUrl;

  TranscribedItem({required this.name, required this.qty, required this.imageUrl});
}
