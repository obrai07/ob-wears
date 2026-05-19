import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/product.dart';
import '../core/theme.dart';
import '../controllers/cart_controller.dart';
import '../core/constants.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late Product product;
  final CartController cartController = Get.find<CartController>();
  
  String _selectedColor = '#1A1A2E';
  String _selectedSize = 'M';
  int _quantity = 1;
  bool _isExpanded = false;

  final List<String> _availableColors = ['#C8174B', '#1A1A2E', '#E6C2BF', '#4A5568'];
  final List<String> _availableSizes = ['XS', 'S', 'M', 'L', 'XL'];

  @override
  void initState() {
    super.initState();
    product = Get.arguments as Product;
  }

  Color _hexToColor(String hexString) {
    var hexColor = hexString.replaceAll("#", "");
    if (hexColor.length == 6) hexColor = "FF$hexColor";
    return Color(int.parse("0x$hexColor"));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.white.withOpacity(0.8),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: AppTheme.secondaryColor),
              onPressed: () => Get.back(),
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
               backgroundColor: Colors.white.withOpacity(0.8),
              child: IconButton(
                icon: const Icon(Icons.favorite_border, color: AppTheme.secondaryColor),
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 400,
              width: double.infinity,
              child: Image.network(
                product.imageUrl.isNotEmpty ? product.imageUrl : AppConstants.placeholderImage,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    color: AppTheme.lightGray,
                    child: const Center(child: CircularProgressIndicator()),
                  );
                },
                errorBuilder: (context, error, stackTrace) => Container(
                  color: AppTheme.lightGray,
                  child: const Icon(Icons.broken_image_outlined, color: AppTheme.darkGray, size: 50),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(32), topRight: Radius.circular(32)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.category.toUpperCase(), style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.darkGray, letterSpacing: 1)),
                  const SizedBox(height: 8),
                  Text(product.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.secondaryColor)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 16),
                      const SizedBox(width: 4),
                      const Text('4.5', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      const SizedBox(width: 4),
                      const Text('(128 reviews)', style: TextStyle(color: AppTheme.darkGray, fontSize: 12)),
                      const Spacer(),
                      Text(
                        'RS${product.price.toStringAsFixed(2)}',
                        style: const TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold, fontSize: 24),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text('SELECT COLOR', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.secondaryColor)),
                  const SizedBox(height: 8),
                  Row(
                    children: _availableColors.map((colorStr) {
                      final isSelected = _selectedColor == colorStr;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedColor = colorStr),
                        child: Container(
                          margin: const EdgeInsets.only(right: 12),
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: isSelected ? AppTheme.primaryColor : Colors.transparent, width: 2),
                          ),
                          child: CircleAvatar(
                            backgroundColor: _hexToColor(colorStr),
                            radius: 16,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('SELECT SIZE', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.secondaryColor)),
                      TextButton(onPressed: () {}, child: const Text('SIZE GUIDE', style: TextStyle(color: AppTheme.primaryColor, fontSize: 12, fontWeight: FontWeight.bold))),
                    ],
                  ),
                  Row(
                    children: _availableSizes.map((size) {
                      final isSelected = _selectedSize == size;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedSize = size),
                        child: Container(
                          margin: const EdgeInsets.only(right: 8),
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: isSelected ? AppTheme.secondaryColor : AppTheme.lightGray,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              size,
                              style: TextStyle(
                                color: isSelected ? Colors.white : AppTheme.secondaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                  const Text('PRODUCT DETAILS', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.secondaryColor)),
                   const SizedBox(height: 8),
                   Text(
                     product.description,
                     maxLines: _isExpanded ? null : 3,
                     overflow: _isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
                     style: const TextStyle(color: AppTheme.darkGray, height: 1.5),
                   ),
                   GestureDetector(
                     onTap: () => setState(() => _isExpanded = !_isExpanded),
                     child: Text(
                       _isExpanded ? 'Read less ▲' : 'Read more ▼',
                       style: const TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold),
                     )
                   ),
                   const SizedBox(height: 100),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))
          ]
        ),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppTheme.lightGray,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  IconButton(icon: const Icon(Icons.remove, size: 20), onPressed: () {
                    if (_quantity > 1) setState(() => _quantity--);
                  }),
                  Text('$_quantity', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  IconButton(icon: const Icon(Icons.add, size: 20), onPressed: () {
                    setState(() => _quantity++);
                  }),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  for (int i=0; i<_quantity; i++) {
                    cartController.addToCart(product, _selectedSize, _selectedColor);
                  }
                  Get.snackbar(
                    'Success',
                    'Your Item Succesfully Added to cart ',
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.green,
                    colorText: Colors.white,
                    margin: const EdgeInsets.all(16),
                    icon: const Icon(Icons.check_circle, color: Colors.white),
                  );
                  Future.delayed(const Duration(seconds: 1), () {
                    Get.back();
                  });
                },
                icon: const Icon(Icons.shopping_bag_outlined),
                label: const Text('ADD TO CART'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
