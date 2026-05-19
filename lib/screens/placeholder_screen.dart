import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/theme.dart';

class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final String title = Get.arguments ?? 'Coming Soon';

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        title: Text(title, style: const TextStyle(color: AppTheme.primaryColor)),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.construction, size: 80, color: AppTheme.lightGray),
            const SizedBox(height: 24),
            Text(
              '$title',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppTheme.secondaryColor,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'This feature is currently under development.',
              style: TextStyle(color: AppTheme.darkGray),
            ),
          ],
        ),
      ),
    );
  }
}
