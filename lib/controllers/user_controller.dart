import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart' as auth;
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user.dart';

class UserController extends GetxController {
  var user = Rx<User?>(null);
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  void onInit() {
    super.onInit();
    auth.FirebaseAuth.instance.authStateChanges().listen((auth.User? authUser) {
      if (authUser != null) {
        _syncUser(authUser);
      } else {
        user.value = null;
      }
    });
  }

  void _syncUser(auth.User authUser) {
    _firestore.collection('users').doc(authUser.uid).snapshots().listen((doc) async {
      if (doc.exists) {
        user.value = User.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      } else {
        final defaultImage = 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&q=80&w=200&h=200';
        final newUser = User(
          id: authUser.uid,
          name: authUser.displayName ?? 'New User',
          email: authUser.email ?? '',
          profileImage: defaultImage,
        );
        await _firestore.collection('users').doc(authUser.uid).set(newUser.toMap());
        user.value = newUser;
      }
    });
  }

  Future<void> updateProfileImage(String imageUrl) async {
    if (user.value != null) {
      await _firestore.collection('users').doc(user.value!.id).update({'profileImage': imageUrl});
    }
  }
}
