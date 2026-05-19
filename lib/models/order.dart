import 'cart_item.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Order {
  final String id;
  final String userId;
  final List<CartItem> items;
  final double subtotal;
  final double shipping;
  final double discount;
  final double total;
  final String status;
  final DateTime date;
  final String deliveryMethod;
  final String paymentMethod;
  final String fullName;
  final String phoneNumber;
  final String shippingAddress;

  Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.subtotal,
    required this.shipping,
    required this.discount,
    required this.total,
    required this.status,
    required this.date,
    required this.deliveryMethod,
    required this.paymentMethod,
    required this.fullName,
    required this.phoneNumber,
    required this.shippingAddress,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'items': items.map((item) => item.toMap()).toList(),
      'subtotal': subtotal,
      'shipping': shipping,
      'discount': discount,
      'total': total,
      'status': status,
      'date': Timestamp.fromDate(date),
      'deliveryMethod': deliveryMethod,
      'paymentMethod': paymentMethod,
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'shippingAddress': shippingAddress,
    };
  }

  factory Order.fromMap(Map<String, dynamic> map, String documentId) {
    final rawItems = map['items'] as List<dynamic>? ?? [];
    final itemsList = rawItems
        .map((item) => CartItem.fromMap(Map<String, dynamic>.from(item)))
        .toList();

    return Order(
      id: documentId,
      userId: map['userId'] ?? '',
      items: itemsList,
      subtotal: (map['subtotal'] ?? 0.0).toDouble(),
      shipping: (map['shipping'] ?? 0.0).toDouble(),
      discount: (map['discount'] ?? 0.0).toDouble(),
      total: (map['total'] ?? 0.0).toDouble(),
      status: map['status'] ?? 'Pending',
      date: map['date'] != null ? (map['date'] as Timestamp).toDate() : DateTime.now(),
      deliveryMethod: map['deliveryMethod'] ?? '',
      paymentMethod: map['paymentMethod'] ?? '',
      fullName: map['fullName'] ?? '',
      phoneNumber: map['phoneNumber'] ?? '',
      shippingAddress: map['shippingAddress'] ?? '',
    );
  }
}
