import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:get/get.dart';
import '../core/theme.dart';
import '../controllers/cart_controller.dart';

class CartBadge extends StatelessWidget {
  const CartBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();

    return Obx(() {
      return badges.Badge(
        showBadge: cartController.itemCount > 0,
        badgeContent: Text(
          cartController.itemCount.toString(),
          style: const TextStyle(color: Colors.white, fontSize: 10),
        ),
        badgeAnimation: const badges.BadgeAnimation.scale(),
        badgeStyle: const badges.BadgeStyle(
          badgeColor: AppTheme.primaryColor,
          padding: EdgeInsets.all(5),
        ),
        child: const Icon(Icons.shopping_bag_outlined),
      );
    });
  }
}
