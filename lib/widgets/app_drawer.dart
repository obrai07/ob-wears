import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/theme.dart';
import '../core/routes.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: AppTheme.primaryColor),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text('Ob Wears', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('Dress Your Story', style: TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),
          ListTile(leading: const Icon(Icons.home), title: const Text('Home'), onTap: () {
            Get.back();
            Get.offAllNamed(AppRoutes.mainTabBar);
          }),
          ListTile(leading: const Icon(Icons.category), title: const Text('Categories'), onTap: () {
            Get.back();
            Get.toNamed(AppRoutes.womensCollection, arguments: 'ALL');
          }),
          ListTile(leading: const Icon(Icons.shopping_cart), title: const Text('Cart'), onTap: () {
            Get.back();
            Get.toNamed(AppRoutes.cart);
          }),
        ],
      ),
    );
  }
}
