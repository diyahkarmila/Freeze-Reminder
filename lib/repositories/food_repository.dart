import 'package:flutter/material.dart';

import '../models/food_item.dart';
import '../models/new_food_entry.dart';

class FoodRepository {
  final List<FoodItem> _foods = [
    const FoodItem(
      name: 'Stroberi',
      category: 'Sayur',
      quantity: '1 box',
      storage: 'Kulkas',
      expiryDate: '25 Nov 2026',
      remaining: '2 hari lagi',
      image: 'assets/images/onboard_foods.jpg',
      imageAlignment: Alignment(0.7, -0.5),
      status: FoodStatus.expiring,
    ),
    const FoodItem(
      name: 'Telur',
      category: 'Telur',
      quantity: '6 pcs',
      storage: 'Kulkas',
      expiryDate: '30 Nov 2026',
      remaining: '7 hari lagi',
      image: 'assets/images/onboard_eggs.jpg',
      imageAlignment: Alignment.center,
      status: FoodStatus.fresh,
    ),
    const FoodItem(
      name: 'Brokoli',
      category: 'Sayur',
      quantity: '1 batang',
      storage: 'Kulkas',
      expiryDate: '27 Nov 2026',
      remaining: '4 hari lagi',
      image: 'assets/images/onboard_foods.jpg',
      imageAlignment: Alignment(0.7, 0.8),
      status: FoodStatus.fresh,
    ),
    const FoodItem(
      name: 'Salmon',
      category: 'Ikan',
      quantity: '250 g',
      storage: 'Freezer',
      expiryDate: '18 Des 2026',
      remaining: '25 hari lagi',
      image: 'assets/images/salmon_thumb.jpg',
      imageAlignment: Alignment.center,
      status: FoodStatus.fresh,
    ),
  ];

  List<FoodItem> getAll() => List.unmodifiable(_foods);

  void add(NewFoodEntry entry) {
    final today = DateUtils.dateOnly(DateTime.now());
    final daysRemaining = entry.expiryDate.difference(today).inDays;
    final status = daysRemaining < 0
        ? FoodStatus.expired
        : daysRemaining <= 3
            ? FoodStatus.expiring
            : FoodStatus.fresh;
    final remaining = daysRemaining < 0
        ? '${-daysRemaining} hari lalu'
        : daysRemaining == 0
            ? 'Hari ini'
            : '$daysRemaining hari lagi';

    _foods.insert(
      0,
      FoodItem(
        name: entry.name,
        category: entry.category,
        quantity: '',
        storage: entry.storage,
        expiryDate: _formatDate(entry.expiryDate),
        remaining: remaining,
        shelfLifeDays: entry.shelfLifeDays,
        image: 'assets/images/onboard_foods.jpg',
        imageAlignment: Alignment.center,
        status: status,
      ),
    );
  }

  void update(int index, FoodItem food) {
    _foods[index] = food;
  }

  void delete(FoodItem food) {
    _foods.remove(food);
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }
}
