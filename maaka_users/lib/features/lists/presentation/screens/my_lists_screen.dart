import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import 'create_list_screen.dart';

class MyListsScreen extends StatelessWidget {
  final String category;
  const MyListsScreen({super.key, this.category = 'Groceries'});

  @override
  Widget build(BuildContext context) {
    final primaryColor = category == 'Groceries' ? const Color(0xFF13EC6D) : const Color(0xFFC20E3C);
    final secondaryColor = category == 'Groceries' ? const Color(0xFFF0FDF4) : const Color(0xFFFDF2F4);
    
    // Mock shop-based lists data
    final shopLists = _getShopLists();
    
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        title: Text("My $category Lists", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: const Color(0xFF333333))),
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          if (shopLists.isEmpty)
            Expanded(child: _buildEmptyState(context, primaryColor))
          else
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: shopLists.length,
                itemBuilder: (context, index) {
                  final shopList = shopLists[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4)],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            category == 'Groceries' ? Icons.local_grocery_store : Icons.kebab_dining,
                            color: primaryColor,
                            size: 30,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                shopList['shopName'],
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF333333),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${shopList['itemCount']} items',
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Last updated: ${shopList['lastUpdated']}',
                                style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  color: Colors.grey[400],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '₹${shopList['total']}',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: primaryColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          Container(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 96), // Added bottom padding for nav bar
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => CreateListScreen(category: category)));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 4,
                  shadowColor: primaryColor.withOpacity(0.4),
                ),
                icon: const Icon(Icons.add),
                label: Text("Create New List", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => CreateListScreen(category: category)));
        },
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: Text("Create List", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, Color primaryColor) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.list_alt, size: 64, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text("No $category lists yet", style: GoogleFonts.poppins(fontSize: 18, color: Colors.grey)),
          const SizedBox(height: 8),
          Text("Create your first list to get started", style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey.shade400)),
        ],
      ),
    );
  }


  List<Map<String, dynamic>> _getShopLists() {
    if (category == 'Groceries') {
      return [
        {
          'shopName': 'Karthi Grocerys',
          'itemCount': 12,
          'total': '450',
          'lastUpdated': '2 hours ago',
        },
        {
          'shopName': 'Naveen Dept.',
          'itemCount': 8,
          'total': '320',
          'lastUpdated': '1 day ago',
        },
        {
          'shopName': 'Praveen Shop',
          'itemCount': 5,
          'total': '180',
          'lastUpdated': '3 days ago',
        },
      ];
    } else {
      return [
        {
          'shopName': 'Fresh Meat Mart',
          'itemCount': 6,
          'total': '850',
          'lastUpdated': '1 hour ago',
        },
        {
          'shopName': 'JK Broilers',
          'itemCount': 4,
          'total': '620',
          'lastUpdated': '5 hours ago',
        },
      ];
    }
  }
}
