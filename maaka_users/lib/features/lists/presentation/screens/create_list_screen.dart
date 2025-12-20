import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../cart/presentation/bloc/cart_bloc.dart';
import '../../../cart/presentation/screens/cart_summary_screen.dart';
import '../../../orders/presentation/screens/meat_order_details_screen.dart';
import 'voice_list_screen.dart';

class CreateListScreen extends StatefulWidget {
  final String category;
  const CreateListScreen({super.key, this.category = 'Groceries'});

  @override
  State<CreateListScreen> createState() => _CreateListScreenState();
}

class _CreateListScreenState extends State<CreateListScreen> {
  bool _isVoiceMode = false;
  final List<ListItemData> _items = [
    ListItemData(name: 'Red Apples', qty: '1', unit: 'kg'),
    ListItemData(name: 'Bananas', qty: '12', unit: 'pcs'),
    ListItemData(name: 'Whole Milk', qty: '2', unit: 'L'),
    ListItemData(name: 'Broccoli', qty: '500', unit: 'g'),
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
        title: Text("Create ${widget.category} List", style: GoogleFonts.workSans(fontWeight: FontWeight.bold, fontSize: 20, color: AppColors.textMain)),
      ),
      body: _isVoiceMode ? _buildVoiceMode() : _buildTextMode(),
    );
  }

  Widget _buildVoiceMode() {
    final primaryColor = widget.category == 'Groceries' ? const Color(0xFF13EC6D) : const Color(0xFFC20E3C);
    
    return Column(
      children: [
        Expanded(
          child: Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4)],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("TRANSCRIBED ITEMS", style: GoogleFonts.workSans(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey.shade500, letterSpacing: 0.5)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text("${_items.length} items", style: GoogleFonts.workSans(fontSize: 12, fontWeight: FontWeight.w600, color: primaryColor)),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.builder(
                    itemCount: _items.length,
                    itemBuilder: (context, index) => _buildVoiceItem(_items[index], index),
                  ),
                ),
              ],
            ),
          ),
        ),
        _buildVoiceControls(),
        _buildBottomButton(),
      ],
    );
  }

  Widget _buildVoiceItem(ListItemData item, int index) {
    final primaryColor = widget.category == 'Groceries' ? const Color(0xFF13EC6D) : const Color(0xFFC20E3C);
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 2)],
            ),
            child: Icon(Icons.apple, color: primaryColor, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey[900])),
                const SizedBox(height: 4),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.remove_circle_outline, color: Colors.grey[400], size: 16),
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.zero,
                    ),
                    const SizedBox(width: 8),
                    Text("${item.qty} ${item.unit}", style: GoogleFonts.workSans(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey[600])),
                    const SizedBox(width: 8),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.add_circle_outline, color: Colors.grey[400], size: 16),
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => setState(() => _items.removeAt(index)),
            icon: Icon(Icons.delete_outline, color: Colors.red[400]),
          ),
        ],
      ),
    );
  }

  Widget _buildVoiceControls() {
    final primaryColor = widget.category == 'Groceries' ? const Color(0xFF13EC6D) : const Color(0xFFC20E3C);
    
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
            ),
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: primaryColor,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: primaryColor.withOpacity(0.4), blurRadius: 8, offset: const Offset(0, 4))],
              ),
              child: Icon(Icons.mic, color: widget.category == 'Groceries' ? const Color(0xFF0D1B13) : Colors.white, size: 48),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text("Tap to speak items", style: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.grey[500])),
        const SizedBox(height: 4),
        Text('"Add milk, eggs, and bread"', style: GoogleFonts.workSans(fontSize: 12, color: Colors.grey[400])),
        const SizedBox(height: 24),
        OutlinedButton.icon(
          onPressed: () => setState(() => _isVoiceMode = false),
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            side: BorderSide(color: Colors.grey[300]!),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          ),
          icon: Icon(Icons.keyboard, color: Colors.grey[600]),
          label: Text("Switch to Text Input", style: GoogleFonts.workSans(fontWeight: FontWeight.w600, color: Colors.grey[600])),
        ),
        const SizedBox(height: 16),
        TextButton(
          onPressed: () => setState(() => _items.clear()),
          child: Text("Clear all", style: GoogleFonts.workSans(fontSize: 14, color: Colors.grey, decoration: TextDecoration.underline)),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildTextMode() {
    final primaryColor = widget.category == 'Groceries' ? const Color(0xFF13EC6D) : const Color(0xFFC20E3C);
    
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("What do you need today?", style: GoogleFonts.workSans(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.textMain, height: 1.1)),
                const SizedBox(height: 8),
                Text("Add items with their quantity and unit to create a precise list.", style: GoogleFonts.workSans(fontSize: 14, color: primaryColor.withOpacity(0.8))),
                
                const SizedBox(height: 20),
                
                // Voice/Text Switch Button
                GestureDetector(
                  onTap: () => setState(() => _isVoiceMode = true),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.1),
                      border: Border.all(color: primaryColor.withOpacity(0.2)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                              child: Icon(Icons.mic, color: primaryColor),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Switch to Voice Input", style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textMain)),
                                Text("Dictate your list hands-free", style: GoogleFonts.workSans(fontSize: 12, color: primaryColor)),
                              ],
                            ),
                          ],
                        ),
                        Icon(Icons.arrow_forward, color: primaryColor, size: 20),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
        
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              if (index < _items.length) {
                 return Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: _buildItemRow(index, _items[index]));
              }
              // Last item is Add Button
              return Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                child: OutlinedButton.icon(
                  onPressed: () => setState(() => _items.add(ListItemData())),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.white,
                    side: BorderSide(color: Colors.grey.shade200),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  icon: Icon(Icons.add, color: primaryColor),
                  label: Text("Add another item", style: GoogleFonts.workSans(fontSize: 16, fontWeight: FontWeight.w500, color: primaryColor)),
                ),
              );
            },
            childCount: _items.length + 1,
          ),
        ),
        
        SliverFillRemaining(
          hasScrollBody: false,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.backgroundLight,
                border: Border(top: BorderSide(color: Colors.grey.shade100)),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("FREQUENT ITEMS", style: GoogleFonts.workSans(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey.shade400, letterSpacing: 0.5)),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildFrequentItem("Eggs"),
                        _buildFrequentItem("Milk"),
                        _buildFrequentItem("Bread"),
                        _buildFrequentItem("Bananas"),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.playlist_add_check, color: primaryColor.withOpacity(0.8)),
                          const SizedBox(width: 8),
                          Text("${_items.length} items added", style: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.w500, color: primaryColor.withOpacity(0.8))),
                        ],
                      ),
                      TextButton(
                        onPressed: () => setState(() => _items.clear()),
                        child: Text("Clear all", style: GoogleFonts.workSans(fontSize: 14, color: Colors.grey, decoration: TextDecoration.underline)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (widget.category == 'Meat') {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const MeatOrderDetailsScreen()));
                        } else {
                          for (var item in _items) {
                            if (item.name.isNotEmpty) {
                              context.read<CartBloc>().add(AddToCart({
                                'name': item.name,
                                'description': '${item.qty} ${item.unit}',
                                'price': 3.50,
                                'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuBH34i90ugljpcLLdfmH1VwCM0M9D_dz_47LKI6JATjvmmhk92fOCa0ZqxaiGoGktq0-wPG4LhItyIEEX5LZCKorOFqzv30DT2gkMJERVjiB6g3DcHerqZSXSZcy46eLqCENhFlrIKxkmnk8GV3YMj5CybftpPBeNS36pub0Qk-tkeh_frnFSqyxR-pRUfOM_e3RFafQRhaPGDfqH9FT7qHC1eiLsD4PKIAFOUD4iigfJkwCWYGE5pTf6ngE1bGx8v0ZjsInDIYEKk',
                              }));
                            }
                          }
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Items added to cart!")));
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const CartSummaryScreen()));
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 4,
                        shadowColor: primaryColor.withOpacity(0.4),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Add to Cart", style: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(width: 8),
                          const Icon(Icons.shopping_cart, size: 20),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomButton() {
    final primaryColor = widget.category == 'Groceries' ? const Color(0xFF13EC6D) : const Color(0xFFC20E3C);
    
    return Container(
      padding: const EdgeInsets.all(20),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: () {
            if (widget.category == 'Meat') {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const MeatOrderDetailsScreen()));
            } else {
              for (var item in _items) {
                if (item.name.isNotEmpty) {
                  context.read<CartBloc>().add(AddToCart({
                    'name': item.name,
                    'description': '${item.qty} ${item.unit}',
                    'price': 3.50,
                    'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuBH34i90ugljpcLLdfmH1VwCM0M9D_dz_47LKI6JATjvmmhk92fOCa0ZqxaiGoGktq0-wPG4LhItyIEEX5LZCKorOFqzv30DT2gkMJERVjiB6g3DcHerqZSXSZcy46eLqCENhFlrIKxkmnk8GV3YMj5CybftpPBeNS36pub0Qk-tkeh_frnFSqyxR-pRUfOM_e3RFafQRhaPGDfqH9FT7qHC1eiLsD4PKIAFOUD4iigfJkwCWYGE5pTf6ngE1bGx8v0ZjsInDIYEKk',
                  }));
                }
              }
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Items added to cart!")));
              Navigator.push(context, MaterialPageRoute(builder: (_) => const CartSummaryScreen()));
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 4,
            shadowColor: primaryColor.withOpacity(0.4),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Add to Cart", style: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(width: 8),
              const Icon(Icons.shopping_cart, size: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildItemRow(int index, ListItemData item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: TextField(
              controller: TextEditingController(text: item.name),
              onChanged: (val) => item.name = val,
              decoration: InputDecoration(
                hintText: "Item Name",
                hintStyle: TextStyle(color: Colors.grey.shade300),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
              style: GoogleFonts.workSans(fontSize: 16, color: AppColors.textMain),
            ),
          ),
          const SizedBox(width: 8),
          Container(width: 1, height: 24, color: Colors.grey.shade100),
          const SizedBox(width: 8),
          Expanded(
            flex: 1,
            child: TextField(
              controller: TextEditingController(text: item.qty),
              onChanged: (val) => item.qty = val,
              textAlign: TextAlign.right,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Qty",
                hintStyle: TextStyle(color: Colors.grey.shade300),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
              style: GoogleFonts.workSans(fontSize: 16, color: AppColors.textMain),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 1,
            child: TextField(
              controller: TextEditingController(text: item.unit),
              onChanged: (val) => item.unit = val,
              decoration: InputDecoration(
                hintText: "Unit",
                hintStyle: TextStyle(color: Colors.grey.shade300),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
              style: GoogleFonts.workSans(fontSize: 16, color: AppColors.textMain),
            ),
          ),
          IconButton(
            icon: Icon(Icons.close, color: Colors.grey.shade300, size: 20),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            onPressed: () => setState(() => _items.removeAt(index)),
          ),
        ],
      ),
    );
  }

  Widget _buildFrequentItem(String name) {
    final primaryColor = widget.category == 'Groceries' ? const Color(0xFF13EC6D) : const Color(0xFFC20E3C);
    
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: ActionChip(
        label: Text(name),
        avatar: Icon(Icons.add, size: 16, color: primaryColor),
        backgroundColor: Colors.white,
        side: BorderSide(color: Colors.grey.shade200),
        labelStyle: GoogleFonts.workSans(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textMain),
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        onPressed: () {
          setState(() {
            _items.add(ListItemData(name: name));
          });
        },
      ),
    );
  }
}

class ListItemData {
  String name;
  String qty;
  String unit;

  ListItemData({this.name = '', this.qty = '', this.unit = ''});
}