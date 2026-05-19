import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/theme.dart';
import '../controllers/cart_controller.dart';
import '../widgets/custom_button.dart';
import '../core/routes.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final CartController cartController = Get.find<CartController>();
  String _deliveryMethod = 'Standard';
  String _paymentMethod = 'Card';

  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Widget _buildSectionHeader(String number, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: AppTheme.primaryColor,
              shape: BoxShape.circle,
            ),
            child: Text(number, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          const SizedBox(width: 12),
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.secondaryColor)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Get.back()),
        title: const Text('Checkout', style: TextStyle(color: AppTheme.primaryColor)),
        actions: [
          IconButton(icon: const Icon(Icons.help_outline), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('01', 'Delivery Details'),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.location_on_outlined, size: 16, color: AppTheme.primaryColor),
                label: const Text('Use Current Location', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
              ),
            ),
            const Text('FULL NAME', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.darkGray, letterSpacing: 1)),
            const SizedBox(height: 8),
            TextField(controller: _fullNameController, decoration: const InputDecoration(hintText: 'Shimak Sultan')),
            const SizedBox(height: 16),
            const Text('PHONE NUMBER', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.darkGray, letterSpacing: 1)),
            const SizedBox(height: 8),
            TextField(controller: _phoneController, decoration: const InputDecoration(hintText: '+94 77 123 4567')),
            const SizedBox(height: 16),
            const Text('SHIPPING ADDRESS', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.darkGray, letterSpacing: 1)),
            const SizedBox(height: 8),
            TextField(controller: _addressController, maxLines: 3, decoration: const InputDecoration(hintText: 'Street name, apartment, suite...')),
            
            const SizedBox(height: 24),
            _buildSectionHeader('02', 'Delivery Method'),
            Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  RadioListTile(
                    value: 'Standard',
                    groupValue: _deliveryMethod,
                    onChanged: (val) => setState(() => _deliveryMethod = val.toString()),
                    activeColor: AppTheme.primaryColor,
                    title: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Standard Delivery', style: TextStyle(fontWeight: FontWeight.bold)),
                        Text('Free', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    subtitle: const Text('Estimated 3-5 business days', style: TextStyle(fontSize: 12, color: AppTheme.darkGray)),
                  ),
                  const Divider(height: 1),
                  RadioListTile(
                    value: 'Express',
                    groupValue: _deliveryMethod,
                    onChanged: (val) => setState(() => _deliveryMethod = val.toString()),
                    activeColor: AppTheme.primaryColor,
                    title: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Express Shipping', style: TextStyle(fontWeight: FontWeight.bold)),
                        Text('RS15.00', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    subtitle: const Text('Delivery in 1-2 business days', style: TextStyle(fontSize: 12, color: AppTheme.darkGray)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            _buildSectionHeader('03', 'Payment Method'),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => setState(() => _paymentMethod = 'Card'),
                    icon: const Icon(Icons.credit_card, size: 16),
                    label: const Text('Card'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _paymentMethod == 'Card' ? AppTheme.secondaryColor : AppTheme.lightGray,
                      foregroundColor: _paymentMethod == 'Card' ? Colors.white : AppTheme.secondaryColor,
                      elevation: 0,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => setState(() => _paymentMethod = 'COD'),
                    icon: const Icon(Icons.money, size: 16),
                    label: const Text('COD'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _paymentMethod == 'COD' ? AppTheme.secondaryColor : AppTheme.lightGray,
                      foregroundColor: _paymentMethod == 'COD' ? Colors.white : AppTheme.secondaryColor,
                      elevation: 0,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => setState(() => _paymentMethod = 'PayPal'),
                    icon: const Icon(Icons.paypal, size: 16),
                    label: const Text('PayPal'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _paymentMethod == 'PayPal' ? AppTheme.secondaryColor : AppTheme.lightGray,
                      foregroundColor: _paymentMethod == 'PayPal' ? Colors.white : AppTheme.secondaryColor,
                      elevation: 0,
                    ),
                  ),
                ),
              ],
            ),
            if (_paymentMethod == 'Card') ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     const Text('CARD NUMBER', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.darkGray, letterSpacing: 1)),
                     const SizedBox(height: 8),
                     const TextField(
                       decoration: InputDecoration(hintText: '0000 0000 0000 0000', suffixIcon: Icon(Icons.credit_card), fillColor: Colors.white),
                     ),
                     const SizedBox(height: 16),
                     Row(
                       children: [
                         Expanded(
                           child: Column(
                             crossAxisAlignment: CrossAxisAlignment.start,
                             children: [
                               const Text('EXPIRY DATE', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.darkGray, letterSpacing: 1)),
                               const SizedBox(height: 8),
                               const TextField(decoration: InputDecoration(hintText: 'MM/YY', fillColor: Colors.white)),
                             ],
                           )
                         ),
                         const SizedBox(width: 16),
                         Expanded(
                           child: Column(
                             crossAxisAlignment: CrossAxisAlignment.start,
                             children: [
                               const Text('CVV', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.darkGray, letterSpacing: 1)),
                               const SizedBox(height: 8),
                               const TextField(obscureText: true, decoration: InputDecoration(hintText: '***', fillColor: Colors.white)),
                             ],
                           )
                         ),
                       ],
                     )
                  ],
                ),
              ),
            ],

            const SizedBox(height: 24),
            _buildSectionHeader('04', 'Order Summary'),
            ...cartController.cartItems.map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(item.product.imageUrl, width: 60, height: 60, fit: BoxFit.cover),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.product.name, style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.secondaryColor)),
                          Text('Size: ${item.selectedSize} • Color: ${item.selectedColor}', style: const TextStyle(color: AppTheme.darkGray, fontSize: 12)),
                          const SizedBox(height: 4),
                          Text('RS${item.product.price.toStringAsFixed(2)}', style: const TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
                        ],
                      )
                    )
                  ],
                ),
              );
            }),
            const Divider(height: 32),
            Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 const Text('Subtotal', style: TextStyle(color: AppTheme.darkGray)),
                 Text('RS${cartController.subtotal.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
               ],
             ),
             const SizedBox(height: 8),
             const Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 Text('Shipping', style: TextStyle(color: AppTheme.darkGray)),
                 Text('Free', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
               ],
             ),
             const SizedBox(height: 16),
             Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 const Text('Total', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppTheme.secondaryColor)),
                 Text('RS${cartController.total.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: AppTheme.primaryColor)),
               ],
             ),
             const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: CustomButton(
                  text: 'PLACE ORDER',
                  onPressed: () async {
                    final fullName = _fullNameController.text.trim();
                    final phone = _phoneController.text.trim();
                    final address = _addressController.text.trim();

                    if (fullName.isEmpty) {
                      Get.snackbar("Required", "Please enter your full name", snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
                      return;
                    }
                    if (phone.isEmpty) {
                      Get.snackbar("Required", "Please enter your phone number", snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
                      return;
                    }
                    if (address.isEmpty) {
                      Get.snackbar("Required", "Please enter your shipping address", snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
                      return;
                    }
                    if (cartController.cartItems.isEmpty) {
                      Get.snackbar("Empty Cart", "Your cart is empty", snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
                      return;
                    }

                    // Show loader during Firestore upload
                    Get.dialog(
                      const Center(child: CircularProgressIndicator()),
                      barrierDismissible: false,
                    );

                    final success = await cartController.placeOrder(
                      fullName: fullName,
                      phoneNumber: phone,
                      shippingAddress: address,
                      deliveryMethod: _deliveryMethod,
                      paymentMethod: _paymentMethod,
                    );

                    // Dismiss loader
                    Get.back();

                    if (success) {
                      Get.snackbar(
                        "Success", 
                        "Your order has been placed successfully", 
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: Colors.green,
                        colorText: Colors.white,
                      );
                      Future.delayed(const Duration(seconds: 2), () => Get.offAllNamed(AppRoutes.mainTabBar));
                    }
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
