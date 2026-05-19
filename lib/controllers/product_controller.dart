import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

class ProductController extends GetxController {
  var allProducts = <Product>[].obs;
  var featuredProducts = <Product>[].obs;
  var trendingProducts = <Product>[].obs;

  var isLoading = true.obs;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  void onInit() {
    super.onInit();
    _bindProductsStream();
  }

  void _bindProductsStream() {
    // Set a timeout fallback in case Firestore is slow or unresponsive
    Future.delayed(const Duration(seconds: 5), () {
      if (isLoading.value) {
        isLoading(false);
      }
    });

    _firestore.collection('products').snapshots().listen((snapshot) {
      isLoading(true);
      try {
        if (snapshot.docs.isEmpty) {
          allProducts.clear();
          featuredProducts.clear();
          trendingProducts.clear();
          print("No products found in Firestore.");
        } else {
          final products = snapshot.docs.map((doc) {
            final data = doc.data();
            return Product.fromMap(data, doc.id);
          }).toList();
          
          allProducts.assignAll(products);
          
          if (products.length >= 3) {
            featuredProducts.assignAll(products.sublist(0, 3));
            trendingProducts.assignAll(products.sublist(0, products.length > 5 ? 5 : products.length));
          } else {
            featuredProducts.assignAll(products);
            trendingProducts.assignAll(products);
          }
        }
      } catch (e) {
        print("Error mapping products: $e");
      } finally {
        isLoading(false);
      }
    }, onError: (error) {
      print("Firestore error: $error");
      isLoading(false);
    });
  }

  Future<void> addProduct(Product product) async {
    try {
      await _firestore.collection('products').add(product.toMap());
      Get.snackbar('Success', 'Product added successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to add product: $e');
    }
  }

  Future<void> updateProduct(Product product) async {
    try {
      await _firestore.collection('products').doc(product.id).update(product.toMap());
      Get.snackbar('Success', 'Product updated successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to update product: $e');
    }
  }

  Future<void> deleteProduct(String id) async {
    try {
      await _firestore.collection('products').doc(id).delete();
      Get.snackbar('Success', 'Product deleted successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete product: $e');
    }
  }
}
