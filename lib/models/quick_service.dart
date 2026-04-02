import 'package:flutter/material.dart';

class QuickService {
  const QuickService({
    required this.id,
    required this.title,
    required this.priceLabel,
    required this.icon,
  });

  final String id;
  final String title;
  final String priceLabel;
  final IconData icon;
}
