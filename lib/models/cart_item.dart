import 'product.dart';

class CartItem {
  final int id; // Cart ID
  final int quantity;
  final Product product;

  CartItem({
    required this.id,
    required this.quantity,
    required this.product,
  });

  static CartItem fromJson(Map<String, Object?> json) {
    return CartItem(
      id: json['id'] as int,
      quantity: json['quantity'] as int,
      product: Product(
        id: json['productId'] as int,
        name: json['name'] as String,
        description: json['description'] as String? ?? '',
        price: (json['price'] as num).toDouble(),
        imageUrl: json['imageUrl'] as String,
        category: json['category'] as String,
      ),
    );
  }
}
