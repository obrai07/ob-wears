import 'dart:typed_data';

class User {
  final String id;
  final String name;
  final String email;
  final String profileImage;
  final Uint8List? profileBytes;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.profileImage,
    this.profileBytes,
  });

  factory User.fromMap(Map<String, dynamic> data, String documentId) {
    return User(
      id: documentId,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      profileImage: data['profileImage'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'profileImage': profileImage,
    };
  }

  User copyWith({
    String? name,
    String? email,
    String? profileImage,
    Uint8List? profileBytes,
  }) {
    return User(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      profileImage: profileImage ?? this.profileImage,
      profileBytes: profileBytes ?? this.profileBytes,
    );
  }
}
