import 'product.dart';

class CartItem {
  final String id;
  final Product product;
  int quantity;
  final String selectedColor;
  final String selectedSize;

  CartItem({
    required this.id,
    required this.product,
    this.quantity = 1,
    required this.selectedColor,
    required this.selectedSize,
  });

  Map<String, dynamic> toMap() {
    final productMap = product.toMap();
    productMap['id'] = product.id; // ensure ID is preserved
    return {
      'id': id,
      'product': productMap,
      'quantity': quantity,
      'selectedColor': selectedColor,
      'selectedSize': selectedSize,
    };
  }

  factory CartItem.fromMap(Map<String, dynamic> map) {
    final pMap = Map<String, dynamic>.from(map['product'] ?? {});
    final productId = pMap['id'] ?? '';
    return CartItem(
      id: map['id'] ?? '',
      product: Product.fromMap(pMap, productId),
      quantity: map['quantity'] ?? 1,
      selectedColor: map['selectedColor'] ?? '',
      selectedSize: map['selectedSize'] ?? '',
    );
  }
}
