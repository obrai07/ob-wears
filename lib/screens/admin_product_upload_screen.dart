import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_controller.dart';
import '../models/product.dart';
import '../core/theme.dart';

class AdminProductUploadScreen extends StatefulWidget {
  const AdminProductUploadScreen({super.key});

  @override
  State<AdminProductUploadScreen> createState() => _AdminProductUploadScreenState();
}

class _AdminProductUploadScreenState extends State<AdminProductUploadScreen> {
  final _formKey = GlobalKey<FormState>();
  final ProductController productController = Get.find<ProductController>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _imageUrlController = TextEditingController();

  String _selectedCategory = 'Electronics';
  final List<String> _categories = [
    'Electronics',
    'Fashion',
    'Kitchen',
    'Home Appliances',
    'Furniture',
    'Accessories'
  ];

  bool _isUploading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  void _uploadProduct() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isUploading = true;
      });

      final newProduct = Product(
        id: '', // Firestore will generate this
        name: _nameController.text.trim(),
        description: _descriptionController.text.trim(),
        price: double.parse(_priceController.text.trim()),
        category: _selectedCategory,
        imageUrl: _imageUrlController.text.trim(),
      );

      await productController.addProduct(newProduct);

      setState(() {
        _isUploading = false;
      });

      // Clear the form
      _nameController.clear();
      _descriptionController.clear();
      _priceController.clear();
      _imageUrlController.clear();
      
      Get.snackbar('Success', 'Product added successfully!', 
        snackPosition: SnackPosition.BOTTOM, 
        backgroundColor: Colors.green, 
        colorText: Colors.white
      );
    }
  }

  void _seedProducts() async {
    setState(() {
      _isUploading = true;
    });

    final sampleProducts = [
      Product(
        id: '',
        name: 'Classic Crimson Hoodie',
        description: 'Premium cotton hoodie with a soft brushed interior.',
        price: 3500,
        category: 'Fashion',
        imageUrl: 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=500',
      ),
      Product(
        id: '',
        name: 'Midnight Black Sneakers',
        description: 'Lightweight and durable sneakers for everyday wear.',
        price: 5200,
        category: 'Fashion',
        imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500',
      ),
      Product(
        id: '',
        name: 'Vintage Denim Jacket',
        description: 'Classic fit denim jacket with distressed details.',
        price: 4800,
        category: 'Fashion',
        imageUrl: 'https://images.unsplash.com/photo-1551537482-f2075a1d41f2?w=500',
      ),
      Product(
        id: '',
        name: 'Minimalist Leather Watch',
        description: 'Elegant watch with a genuine leather strap.',
        price: 2900,
        category: 'Accessories',
        imageUrl: 'https://images.unsplash.com/photo-1524592091214-8c97af7c4a47?w=500',
      ),
      Product(
        id: '',
        name: 'Urban Canvas Backpack',
        description: 'Spacious backpack for work and travel.',
        price: 3200,
        category: 'Accessories',
        imageUrl: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500',
      ),
    ];

    for (var product in sampleProducts) {
      await productController.addProduct(product);
    }

    setState(() {
      _isUploading = false;
    });

    Get.snackbar('Success', 'Sample data added successfully!', 
      snackPosition: SnackPosition.BOTTOM, 
      backgroundColor: Colors.blue, 
      colorText: Colors.white
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Product'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              OutlinedButton.icon(
                onPressed: _isUploading ? null : _seedProducts,
                icon: const Icon(Icons.auto_awesome),
                label: const Text('Seed Sample Data'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  side: const BorderSide(color: AppTheme.primaryColor),
                  foregroundColor: AppTheme.primaryColor,
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Product Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value!.isEmpty ? 'Please enter a name' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
                validator: (value) => value!.isEmpty ? 'Please enter a description' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _priceController,
                decoration: const InputDecoration(
                  labelText: 'Price',
                  border: OutlineInputBorder(),
                  prefixText: 'RS ',
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Please enter a price';
                  if (double.tryParse(value) == null) return 'Please enter a valid number';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                decoration: const InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(),
                ),
                items: _categories.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedCategory = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _imageUrlController,
                decoration: const InputDecoration(
                  labelText: 'Image URL',
                  border: OutlineInputBorder(),
                  hintText: 'https://images.unsplash.com/...',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Please enter an image URL';
                  if (!value.startsWith('http')) return 'Please enter a valid URL';
                  return null;
                },
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _isUploading ? null : _uploadProduct,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: AppTheme.primaryColor,
                  foregroundColor: Colors.white,
                ),
                child: _isUploading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Text(
                        'Upload Product',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
