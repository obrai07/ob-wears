import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as auth;
import '../models/cart_item.dart';
import '../models/product.dart';

class CartController extends GetxController {
  var cartItems = <CartItem>[].obs;
  var discount = 15.00.obs;
  
  void addToCart(Product product, String size, String color) {
    cartItems.add(CartItem(
      id: DateTime.now().toString(),
      product: product,
      selectedSize: size,
      selectedColor: color,
    ));
    Get.snackbar("Added to cart", "${product.name} added to your cart", snackPosition: SnackPosition.BOTTOM);
  }
  
  void removeFromCart(String id) {
    cartItems.removeWhere((item) => item.id == id);
  }
  
  void incrementQuantity(String id) {
    var index = cartItems.indexWhere((item) => item.id == id);
    if(index != -1) {
      cartItems[index].quantity++;
      cartItems.refresh();
    }
  }
  
  void decrementQuantity(String id) {
    var index = cartItems.indexWhere((item) => item.id == id);
    if(index != -1) {
      if(cartItems[index].quantity > 1) {
        cartItems[index].quantity--;
        cartItems.refresh();
      } else {
        removeFromCart(id);
      }
    }
  }
  
  double get subtotal => cartItems.fold(0.0, (acc, item) => acc + (item.product.price * item.quantity));
  
  double get total => subtotal - discount.value > 0 ? subtotal - discount.value : 0;
  
  int get itemCount => cartItems.length;

  Future<bool> placeOrder({
    required String fullName,
    required String phoneNumber,
    required String shippingAddress,
    required String deliveryMethod,
    required String paymentMethod,
  }) async {
    try {
      final auth.User? currentUser = auth.FirebaseAuth.instance.currentUser;
      final String userId = currentUser?.uid ?? '';
      
      final FirebaseFirestore firestore = FirebaseFirestore.instance;
      
      // Express shipping has a fee of RS15.00, Standard is free (0.0)
      final double shippingFee = deliveryMethod == 'Express' ? 15.0 : 0.0;
      final double orderTotal = total + shippingFee;

      final Map<String, dynamic> orderData = {
        'userId': userId,
        'items': cartItems.map((item) => item.toMap()).toList(),
        'subtotal': subtotal,
        'shipping': shippingFee,
        'discount': discount.value,
        'total': orderTotal,
        'status': 'Pending',
        'date': Timestamp.now(),
        'deliveryMethod': deliveryMethod,
        'paymentMethod': paymentMethod,
        'fullName': fullName,
        'phoneNumber': phoneNumber,
        'shippingAddress': shippingAddress,
      };

      await firestore.collection('orders').add(orderData);
      cartItems.clear();
      return true;
    } catch (e) {
      Get.snackbar('Error', 'Failed to place order: $e', snackPosition: SnackPosition.BOTTOM);
      return false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    // Add some initial mock items to show
    var mockP1 = Product(
      id: 'c1',
      name: 'Atelier Wool Coat',
      description: 'A premium wool coat.',
      price: 285.00,
      category: 'Fashion',
      imageUrl: 'https://images.unsplash.com/photo-1529139574466-a303027c1d8b?auto=format&fit=crop&q=80&w=400&h=600',
      createdAt: DateTime.now(),
    );
    var mockP2 = Product(
      id: 'c2',
      name: 'Classic Sweatshirt',
      description: 'A cozy classic sweatshirt.',
      price: 89.00,
      category: 'Fashion',
      imageUrl: 'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&q=80&w=400&h=600',
      createdAt: DateTime.now(),
    );
     var mockP3 = Product(
      id: 'c3',
      name: 'Essential Sneaker',
      description: 'An essential sneaker for everyday use.',
      price: 145.00,
      category: 'Fashion',
      imageUrl: 'https://images.unsplash.com/photo-1502716119720-b23a93e5fe1b?auto=format&fit=crop&q=80&w=400&h=600',
      createdAt: DateTime.now(),
    );
    cartItems.addAll([
      CartItem(id: '1', product: mockP1, selectedSize: 'M', selectedColor: 'Sand Cream'),
      CartItem(id: '2', product: mockP2, selectedSize: 'L', selectedColor: 'Charcoal'),
      CartItem(id: '3', product: mockP3, selectedSize: '42', selectedColor: 'Pure White'),
    ]);
  }
}
