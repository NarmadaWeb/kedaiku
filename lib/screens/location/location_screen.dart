import 'package:flutter/material.dart';

class LocationScreen extends StatelessWidget {
  const LocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lokasi & Kontak'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 250,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(
                      'https://lh3.googleusercontent.com/aida-public/AB6AXuBzwHxxWmScZlzu8ymRoFURWAx9WfGft5MjTtrO2XixaetSEyfzvuaCBpURm_E1INRHBBhi0VG3ZqxuHrSZ4AwNY_Hku1IH0F4fZYht9HpcmhaXp5Biuz_xBfKsaMXS-QTyDkBbUXbxgGGPmctWHwdzrEXFgnTIVXN0gqjnz2n9ytZ1AtAiRKP8e1kBEC3EUr0I0mLD2VgKGJWn9C3UIT3AV4pDedrKhJMlI51Bff7xBuRehizVpPIU5Q1zwGfUVaY2OTPeaH0Mtkk'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: FloatingActionButton(
                      onPressed: () {},
                      backgroundColor: Theme.of(context).primaryColor,
                      child: const Icon(Icons.directions, color: Colors.black),
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  _buildInfoRow(context, Icons.storefront, 'Kedaiku',
                      isHeader: true),
                  const Divider(height: 32),
                  _buildInfoRow(context, Icons.location_on,
                      'Jl. Ahmad Yani. 12, Narmada, Lombok Barat, 83371, Indonesia'),
                  const SizedBox(height: 16),
                  _buildInfoRow(
                      context, Icons.schedule, 'Senin - Minggu: 09:00 - 21:00'),
                  const SizedBox(height: 16),
                  _buildInfoRow(context, Icons.call, '+62 812-3456-7890'),
                  const SizedBox(height: 16),
                  _buildInfoRow(context, Icons.email, 'kontak@kedaiku.com'),
                  const SizedBox(height: 32),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.map),
                          label: const Text('Buka Peta'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            side: BorderSide(
                                color: Theme.of(context).primaryColor),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.call, color: Colors.black),
                          label: const Text('Hubungi',
                              style: TextStyle(color: Colors.black)),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            backgroundColor: Theme.of(context).primaryColor,
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, IconData icon, String text,
      {bool isHeader = false}) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon,
              color: Theme.of(context).primaryColor, size: isHeader ? 28 : 24),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: isHeader ? 20 : 16,
              fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}
