import 'package:get/get.dart';

import '../screens/login_screen.dart';
import '../screens/registration_screen.dart';
import '../screens/edit_profile_screen.dart';
import '../screens/placeholder_screen.dart';
import '../screens/main_tab_bar_screen.dart';
import '../screens/womens_collection_screen.dart';
import '../screens/product_detail_screen.dart';
import '../screens/cart_screen.dart';
import '../screens/checkout_screen.dart';
import '../screens/admin_product_upload_screen.dart';

class AppRoutes {
  static const String login = '/login';
  static const String registration = '/registration';
  static const String editProfile = '/edit-profile';
  static const String placeholder = '/placeholder';
  static const String mainTabBar = '/';
  
  static const String womensCollection = '/womens-collection';
  static const String productDetail = '/product-detail';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String adminUpload = '/admin-upload';

  static final routes = [
    GetPage(name: login, page: () => const LoginScreen(), transition: Transition.fadeIn),
    GetPage(name: registration, page: () => const RegistrationScreen(), transition: Transition.fadeIn),
    GetPage(name: editProfile, page: () => const EditProfileScreen(), transition: Transition.rightToLeft),
    GetPage(name: placeholder, page: () => const PlaceholderScreen(), transition: Transition.rightToLeft),
    GetPage(name: mainTabBar, page: () => const MainTabBarScreen(), transition: Transition.fadeIn),
    GetPage(name: womensCollection, page: () => const WomensCollectionScreen(), transition: Transition.rightToLeft),
    GetPage(name: productDetail, page: () => const ProductDetailScreen(), transition: Transition.downToUp),
    GetPage(name: cart, page: () => const CartScreen(), transition: Transition.rightToLeft),
    GetPage(name: checkout, page: () => const CheckoutScreen(), transition: Transition.rightToLeft),
    GetPage(name: adminUpload, page: () => const AdminProductUploadScreen(), transition: Transition.rightToLeft),
  ];
}
