import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../../providers/product_provider.dart';
import '../../providers/cart_provider.dart';
import '../../providers/auth_provider.dart';
import '../menu/product_detail_screen.dart';
import '../cart/cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch products initially
    Future.microtask(() =>
        Provider.of<ProductProvider>(context, listen: false).fetchProducts());
    // Fetch cart
    final userId = Provider.of<AuthProvider>(context, listen: false).user?.id;
    if (userId != null) {
      Future.microtask(() =>
          Provider.of<CartProvider>(context, listen: false).fetchCart(userId));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: Icon(Icons.storefront),
        ),
        title: const Text('Kedaiku'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          Consumer<CartProvider>(
            builder: (_, cart, ch) => Stack(
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart_outlined),
                  onPressed: () {
                    Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const CartScreen()));
                  },
                ),
                if (cart.itemCount > 0)
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: theme.primaryColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 16,
                        minHeight: 16,
                      ),
                      child: Text(
                        '${cart.itemCount}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  )
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner Carousel
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: CarouselSlider(
                options: CarouselOptions(
                  height: 180.0,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  aspectRatio: 16 / 9,
                  viewportFraction: 0.9,
                ),
                items: [
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuC4hxvZ6LxeoZnW_1SLuqUpKNLriVSGegQ1sxaxECUqZcEjZpcbKS_6B5f4IyJNrklFA_cHv_xjVRazriQclEXW-B-Wl1nfDSslH7qKKJ8Ke7VgxsPdbrcUR7DNmTyw7PxKXEVg1htDkkwKGmTS5PWur_sV75KZJfxhxNZ5K9LqS6EUaaLNORa7YDTVYrtbHBNmCXZNiMoAwTID-c9CQFmk5OtDRHsCfEffLIz-IYpkTDOomCJHwT6cOb1tk7PLCufWozCck_KNWWI',
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuDK_une8QzjSQJSceCIJct5sMieOGd_ww-vxtMnfIb1RM8dZlvUoMkAQhmkscIv2x4vm4Fs3d3ZH80OlY7FkmibbOU1QMNohWX-5SMrRsSm29wxksDdeD8eouXyc88MbiFvKG3UCxia2SFbIAIITOdvvjV-IOd4kgyF_QnZfFV7qgLffIs3v0RGyO8iBnVnc_zX_maLFyEsiKCH3K2JcNcVaxHP4vgZKGLtEnfni0Gkpv0Bg3XLcXJN1olSpB6zLRXBAFhMgqIfqlA',
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuA44AzYt0p4bYFV6az9Y2vh5dVUL1JnhnsGYuqpw7Bkv2PvQG2sXP5FvaiozUzjAsWFzdZ_5mWHMsDiG7WOTwfimgyqL4z6ceI7wfoiTEg1Bnf1fDfrHKrDcLpy-MmIL2kFNNFAn9J9OGlEVb6tYPiFWBMWUckckvUjOgV-N4OJbEdNUi2F8FjRrjIMzV8_26qmzMuUosr6Pa0QyAnkzDB5BE6TtbykftjsXpsVOrGSljsguovM1gFx4CSH7g-t-7xTlnMVpL9pZyI'
                ].map((i) {
                  return Builder(
                    builder: (BuildContext context) {
                      return Container(
                        width: MediaQuery.of(context).size.width,
                        margin: const EdgeInsets.symmetric(horizontal: 5.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            image: NetworkImage(i),
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  );
                }).toList(),
              ),
            ),

            // Categories
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: const Text(
                'Pilih Kategori',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _buildCategoryChip(context, 'Kopi', true),
                  _buildCategoryChip(context, 'Teh', false),
                  _buildCategoryChip(context, 'Roti & Kue', false),
                  _buildCategoryChip(context, 'Snack', false),
                ],
              ),
            ),

            // Products Grid
            Padding(
              padding: const EdgeInsets.all(16),
              child: const Text(
                'Produk Terbaru',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            Consumer<ProductProvider>(
              builder: (ctx, productData, _) {
                if (productData.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: productData.products.length,
                  itemBuilder: (ctx, i) {
                    final product = productData.products[i];
                    return GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (_) =>
                                ProductDetailScreen(product: product)));
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: theme.cardColor,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(12)),
                                child: Image.network(
                                  product.imageUrl,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  errorBuilder: (context, error, stackTrace) =>
                                      const Center(child: Icon(Icons.error)),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w600),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Rp${product.price.toStringAsFixed(0)}',
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold),
                                      ),
                                      CircleAvatar(
                                        radius: 14,
                                        backgroundColor: theme.primaryColor,
                                        child: const Icon(Icons.add,
                                            size: 18, color: Colors.black),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChip(
      BuildContext context, String label, bool isSelected) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (bool selected) {},
        backgroundColor: theme.brightness == Brightness.dark
            ? Colors.grey[800]
            : Colors.grey[200],
        selectedColor: theme.primaryColor.withOpacity(0.3),
        labelStyle: TextStyle(
          color: isSelected
              ? theme.primaryColor
              : theme.textTheme.bodyMedium?.color,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        showCheckmark: false,
        side: BorderSide(color: Colors.transparent),
      ),
    );
  }
}
