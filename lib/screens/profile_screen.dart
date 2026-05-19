import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/theme.dart';
import '../controllers/user_controller.dart';
import '../controllers/auth_controller.dart';
import '../widgets/custom_button.dart';
import '../widgets/app_drawer.dart';
import '../core/routes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final UserController userController = Get.find<UserController>();
    final AuthController authController = Get.find<AuthController>();

    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: Text('Ob Wears', style: Theme.of(context).textTheme.titleLarge?.copyWith(
          color: AppTheme.primaryColor,
          fontWeight: FontWeight.w900,
        )),
        actions: [
          IconButton(icon: const Icon(Icons.notifications_none), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Obx(() {
              final user = userController.user.value;
              return Column(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundImage: user?.profileBytes != null 
                          ? MemoryImage(user!.profileBytes!) 
                          : (user?.profileImage != null && user!.profileImage.isNotEmpty ? NetworkImage(user.profileImage) : null) as ImageProvider?,
                        child: (user?.profileBytes == null && (user?.profileImage == null || user!.profileImage.isEmpty)) ? const Icon(Icons.person, size: 50) : null,
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: AppTheme.primaryColor,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.edit, color: Colors.white, size: 16),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(user?.name ?? 'User Name', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.secondaryColor)),
                  const SizedBox(height: 4),
                  Text(user?.email ?? 'email@example.com', style: const TextStyle(color: AppTheme.darkGray)),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: 150,
                    child: CustomButton(
                      text: 'Edit Profile',
                      isOutlined: true,
                      onPressed: () => Get.toNamed(AppRoutes.editProfile),
                    ),
                  ),
                ],
              );
            }),
            const SizedBox(height: 32),
            _buildSectionHeader('ACCOUNT'),
            ListTile(
              leading: const Icon(Icons.admin_panel_settings, color: AppTheme.primaryColor),
              title: const Text('Admin: Manage Products', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryColor)),
              trailing: const Icon(Icons.chevron_right, color: AppTheme.primaryColor),
              contentPadding: EdgeInsets.zero,
              onTap: () => Get.toNamed(AppRoutes.adminUpload),
            ),
            _buildListTile(Icons.receipt_long_outlined, 'My Orders'),
            _buildListTile(Icons.favorite_border, 'Wishlist'),
            _buildListTile(Icons.location_on_outlined, 'Saved Addresses'),
            _buildListTile(Icons.credit_card_outlined, 'Payment Methods'),
            
            const SizedBox(height: 24),
            _buildSectionHeader('PREFERENCES'),
            ListTile(
              leading: const Icon(Icons.notifications_none, color: AppTheme.secondaryColor),
              title: const Text('Notifications', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.secondaryColor)),
              trailing: Switch(
                value: true,
                onChanged: (val) {},
                activeThumbColor: AppTheme.primaryColor,
              ),
              contentPadding: EdgeInsets.zero,
              onTap: () => Get.toNamed(AppRoutes.placeholder, arguments: 'Notifications'),
            ),
            _buildListTile(Icons.language, 'Language', trailingText: 'English >'),
            _buildListTile(Icons.attach_money, 'Currency', trailingText: 'LKR (Rs) >'),

            const SizedBox(height: 24),
            _buildSectionHeader('SUPPORT'),
            _buildListTile(Icons.help_outline, 'Help Center'),
            _buildListTile(Icons.privacy_tip_outlined, 'Privacy Policy'),
            _buildListTile(Icons.description_outlined, 'Terms & Conditions'),

            const SizedBox(height: 32),
             SizedBox(
               width: double.infinity,
               child: OutlinedButton.icon(
                 onPressed: () => authController.logout(),
                 icon: const Icon(Icons.logout, color: AppTheme.primaryColor),
                 label: const Text('Logout', style: TextStyle(color: AppTheme.primaryColor)),
                 style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: const BorderSide(color: AppTheme.primaryColor),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
                 ),
               ),
             ),
             const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.darkGray, letterSpacing: 1),
        ),
      ),
    );
  }

  Widget _buildListTile(IconData icon, String title, {String? trailingText}) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.secondaryColor),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.secondaryColor)),
      trailing: trailingText != null 
          ? Text(trailingText, style: const TextStyle(color: AppTheme.darkGray, fontWeight: FontWeight.bold))
          : const Icon(Icons.chevron_right, color: AppTheme.darkGray),
      contentPadding: EdgeInsets.zero,
      onTap: () => Get.toNamed(AppRoutes.placeholder, arguments: title),
    );
  }
}
