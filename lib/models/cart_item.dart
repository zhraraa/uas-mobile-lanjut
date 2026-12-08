import 'package:flutter/material.dart';

class CartItem {
  final int id;
  final String title;
  final double price;
  final double discountPercentage;
  int quantity;
  final IconData placeholderIcon;

  CartItem({
    required this.id,
    required this.title,
    required this.price,
    required this.discountPercentage,
    required this.quantity,
    required this.placeholderIcon,
  });

  double get subtotal => price * quantity;
  double get discountAmount => subtotal * (discountPercentage / 100);
}
