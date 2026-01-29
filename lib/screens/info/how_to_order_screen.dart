import 'package:flutter/material.dart';

class HowToOrderScreen extends StatelessWidget {
  const HowToOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cara Pemesanan'),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // Vertical line
          Positioned(
            left: 40,
            top: 24,
            bottom: 100,
            child: Container(
              width: 2,
              color: Colors.grey[300],
            ),
          ),
          ListView(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 100),
            children: [
              _buildStep(context, '1', 'Pilih Produk', 'Cari dan tambahkan produk favoritmu ke dalam keranjang belanja.', Icons.shopping_cart),
              _buildStep(context, '2', 'Isi Alamat Pengiriman', 'Masukkan alamat lengkapmu agar pesanan sampai tujuan dengan selamat.', Icons.location_on),
              _buildStep(context, '3', 'Lakukan Pembayaran', 'Pilih metode pembayaran yang paling nyaman untukmu.', Icons.credit_card),
              _buildStep(context, '4', 'Tunggu Pesanan Tiba', 'Kami akan segera memproses dan mengirimkan pesananmu.', Icons.local_shipping),
            ],
          ),
          Positioned(
            bottom: 24,
            left: 16,
            right: 16,
            child: ElevatedButton(
              onPressed: () {
                // Navigate to Menu
                // Assuming this is inside the main tabs, we might need to switch tab index
                // But simple navigation is also fine.
                // However, since we are using IndexedStack in MainScreen, popping doesn't switch tab.
                // Let's just pop if pushed, or switch tab if needed.
                // Here we assume it's a tab, but user can "Start Shopping".
                // We'll just pop to root or use a callback if complex.
                // For simplicity, let's just show a snackbar or do nothing as they are already in the app.
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Theme.of(context).primaryColor,
              ),
              child: const Text('Mulai Belanja', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildStep(BuildContext context, String number, String title, String description, IconData icon) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: theme.primaryColor,
              shape: BoxShape.circle,
              border: Border.all(color: theme.scaffoldBackgroundColor, width: 4),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Text(
              number,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: theme.primaryColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: Colors.black87), // Icon color
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          description,
                          style: TextStyle(color: Colors.grey[600], fontSize: 13),
                        ),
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
