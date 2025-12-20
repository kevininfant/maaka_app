import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';

class OrderDetailsScreen extends StatelessWidget {
  final String orderId;
  final String storeName;
  final String status;
  final String date;
  
  const OrderDetailsScreen({
    super.key,
    required this.orderId,
    required this.storeName,
    required this.status,
    required this.date,
  });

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
        title: Text("Order Summary", style: GoogleFonts.workSans(fontWeight: FontWeight.bold, fontSize: 20, color: AppColors.textMain)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Summary
            Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade100)),
              child: Column(
                children: [
                  _buildSummaryItem("Organic Spinach", "2 Bunches", "https://lh3.googleusercontent.com/aida-public/AB6AXuDpC5xU9dY1weaHv7-qD95GCs7dNf_WARoa7z0oC7OOU0oKwIZLUkyIqGMbP8wmu7mk-AjwLOnHXiZuCBc1Ggx6og-31L1RWWG3Ac0CYsgjo-WklhVoA25rpwN7MusUldQo4wRPuIa8WLCaFBIwsPXgNvi0lJeEvy2QjbXfMoMD-CKtQmpKtsqDdA9-QuwcsiegwPwfqAj2vyhUaC68D1OevZzF_61zkXiJmr3W_FolMhcRifJeQSRnCG9dw_bVWQlie9zWdzipeeU"),
                  Divider(height: 1, color: Colors.grey.shade100),
                  _buildSummaryItem("Hass Avocados", "3 Units", "https://lh3.googleusercontent.com/aida-public/AB6AXuB2EhlyHPiDLSd5ZKcoChDjNQEVX-RWtzGU1U4XulH-1B36UPeSVmddcpczdlDAW3q5CSUXm2YLAmY_rZfnjb3aAiWV_-k2MfGsbnP0FuN_RXRFvXWp0LjNDFq1--kMTEwXfRDCF1ateTnIQvlC4fnuP_b23s0xQI-hYck_RCbNHW-JLCVb02_Uewqpbrt-ALA8N2L1zRBMgE_ZRkczfYPFHg0j_JLSQgqLEMZrtchecuiLmYrkwUjYuVJtB5TJyVN4J7nVqv0BJls"),
                  Divider(height: 1, color: Colors.grey.shade100),
                  _buildSummaryItem("Organic Milk", "1 Carton (1L)", "https://lh3.googleusercontent.com/aida-public/AB6AXuALic-2y9dUk1B-1uKpHqr0HIulg84hsX-lnFASY5CShLv5sSiC8gglq87eZcqkBTI_sv4ATGqmBufSHyDwkzp35VE7_xMoeB-xSRyorD6PqN3TQRB670JTiJ1h6kMcqsQAPGczXtbtBRlrxKQgtMXFwYwk23YNAwbKUNyDKOuebSIB_AWK1WQuRYlozTZvxXsMFFFldm8vh4J-FcJT3-xMrvm0gJyCHXIrynNVVOeXeVONiBo4SeCu7McnxEZdSjZiTCwGrtca9_k"),
                  Divider(height: 1, color: Colors.grey.shade100),
                  _buildSummaryItem("Fresh Tomatoes", "1 kg", "https://lh3.googleusercontent.com/aida-public/AB6AXuDAaaVZvpLC3OjDi5GNjUIx4zPFTMpBIrI_gRUOoJFBs_vzR9J9X7D4FM717N3SHYT0wxZoUjjW92P7g8WhL1MGfmQvUTF2AyDM-yqVwu0-SwiOPbbLRBaaA-se8gBIspkMFRrL8oEMfgXDADenLgX6qqD51Z5Dqyw3Bbg1FI3zhOczfcJIObEEMf9c_MBzU6GPIgu6a_BtV6ae2gi7qCuD_fqww1Qbbdu4rJakuSZXd_Mv3yQEKls_AerOHMuZlhm7XcDG_QYI348"),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            // OK Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryGreen,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 4,
                  shadowColor: AppColors.primaryGreen.withOpacity(0.4),
                ),
                child: Text("OK", style: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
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