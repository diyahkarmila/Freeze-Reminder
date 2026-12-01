import 'package:flutter/material.dart';

enum FoodStatus { fresh, expiring, expired }

class FoodItem {
  final String name;
  final String category;
  final String quantity;
  final String storage;
  final String expiryDate;
  final String remaining;
  final int? shelfLifeDays;
  final String image;
  final Alignment imageAlignment;
  final FoodStatus status;

  const FoodItem({
    required this.name,
    required this.category,
    required this.quantity,
    required this.storage,
    required this.expiryDate,
    required this.remaining,
    this.shelfLifeDays,
    required this.image,
    required this.imageAlignment,
    required this.status,
  });
}
