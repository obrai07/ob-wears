import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/theme.dart';
import '../controllers/product_controller.dart';
import '../widgets/product_card.dart';
import '../core/routes.dart';

class WomensCollectionScreen extends StatefulWidget {
  const WomensCollectionScreen({super.key});

  @override
  State<WomensCollectionScreen> createState() => _WomensCollectionScreenState();
}

class _WomensCollectionScreenState extends State<WomensCollectionScreen> {
  final ProductController productController = Get.find<ProductController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Get.back()),
        title: Text(
          'Ob Wears',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppTheme.primaryColor,
            fontWeight: FontWeight.w900,
          ),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.tune), onPressed: () {}),
        ],
      ),
      body: Obx(() {
        if (productController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final String categoryArg = Get.arguments as String? ?? 'Fashion';
        final String displayTitle = categoryArg.toUpperCase() == 'ALL' 
            ? 'All Collections' 
            : '${categoryArg.capitalizeFirst}\'s Collection';

        final products = categoryArg.toUpperCase() == 'ALL'
            ? productController.allProducts.toList()
            : productController.allProducts.where((p) => p.category.toLowerCase() == categoryArg.toLowerCase()).toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(displayTitle, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.secondaryColor)),
                  const SizedBox(height: 4),
                  Text('${products.length} Items found', style: const TextStyle(fontSize: 12, color: AppTheme.darkGray)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            color: AppTheme.lightGray,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('SORT BY: POPULAR', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.secondaryColor)),
                              Icon(Icons.keyboard_arrow_down, size: 16),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.tune, size: 16, color: AppTheme.secondaryColor),
                        label: const Text('FILTER', style: TextStyle(color: AppTheme.secondaryColor)),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          side: const BorderSide(color: AppTheme.secondaryColor),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    children: [
                      Chip(
                        label: const Text('SIZE: M ×', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                        backgroundColor: AppTheme.secondaryColor,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                      ),
                      Chip(
                        label: const Text('COLOR: BLACK ×', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                        backgroundColor: AppTheme.secondaryColor,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text('× CLEAR ALL', style: TextStyle(color: AppTheme.primaryColor, fontSize: 10, fontWeight: FontWeight.bold)),
                      )
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: products.isEmpty
                  ? const Center(
                      child: Text(
                        'No products found in this collection.',
                        style: TextStyle(color: AppTheme.darkGray, fontSize: 16),
                      ),
                    )
                  : GridView.custom(
                      padding: const EdgeInsets.all(16),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 0.6,
                      ),
                      childrenDelegate: SliverChildBuilderDelegate(
                        (context, index) {
                          // Injecting banner between grid rows
                          if (index == 2 && products.length >= 2) {
                            return Container(
                              decoration: BoxDecoration(
                                color: AppTheme.secondaryColor,
                                borderRadius: BorderRadius.circular(16),
                                image: DecorationImage(
                                  image: const NetworkImage('https://images.unsplash.com/photo-1469334031218-e382a71b716b?auto=format&fit=crop&q=80&w=400&h=200'),
                                  fit: BoxFit.cover,
                                  colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.5), BlendMode.darken),
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text('CURATED PICKS', style: TextStyle(color: Colors.white70, fontSize: 10, letterSpacing: 2)),
                                  const SizedBox(height: 8),
                                  const Text('The Resort 24\nCollection', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 16),
                                  ElevatedButton(
                                    onPressed: () {},
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white,
                                      foregroundColor: AppTheme.secondaryColor,
                                      minimumSize: const Size(100, 32),
                                    ),
                                    child: const Text('SHOP NOW'),
                                  )
                                ],
                              ),
                            );
                          }
                          
                          final actualIndex = (index > 2 && products.length >= 2) ? index - 1 : index;
                          if (actualIndex >= products.length) return const SizedBox();

                          return ProductCard(
                            product: products[actualIndex],
                            isStaggered: true,
                            onTap: () {
                              Get.toNamed(AppRoutes.productDetail, arguments: products[actualIndex]);
                            },
                          );
                        },
                        childCount: products.length >= 2 ? products.length + 1 : products.length,
                      ),
                    ),
            )
          ],
        );
      }),
    );
  }
}
