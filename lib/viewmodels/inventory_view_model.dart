import 'package:flutter/foundation.dart';

import '../models/food_item.dart';
import '../models/new_food_entry.dart';
import '../repositories/food_repository.dart';

class InventoryViewModel extends ChangeNotifier {
  InventoryViewModel({FoodRepository? repository})
      : _repository = repository ?? FoodRepository();

  final FoodRepository _repository;
  String query = '';
  String category = 'Semua';
  FoodStatus? statusFilter;
  bool sortByName = false;

  List<FoodItem> get foods {
    final normalizedQuery = query.trim().toLowerCase();
    final items = _repository.getAll().where((food) {
      final matchesQuery = normalizedQuery.isEmpty ||
          food.name.toLowerCase().contains(normalizedQuery) ||
          food.storage.toLowerCase().contains(normalizedQuery);
      final matchesCategory = category == 'Semua' || food.storage == category;
      final matchesStatus = statusFilter == null || food.status == statusFilter;
      return matchesQuery && matchesCategory && matchesStatus;
    }).toList();

    if (sortByName) {
      items.sort((a, b) => a.name.compareTo(b.name));
    }
    return items;
  }

  int statusCount(FoodStatus status) =>
      _repository.getAll().where((food) => food.status == status).length;

  void setQuery(String value) {
    query = value;
    notifyListeners();
  }

  void setCategory(String value) {
    category = value;
    notifyListeners();
  }

  void toggleStatus(FoodStatus value) {
    statusFilter = statusFilter == value ? null : value;
    notifyListeners();
  }

  void setSortByName(bool value) {
    sortByName = value;
    notifyListeners();
  }

  void addFood(NewFoodEntry entry) {
    _repository.add(entry);
    query = '';
    category = 'Semua';
    statusFilter = null;
    notifyListeners();
  }

  void removeFood(FoodItem food) {
    _repository.delete(food);
    notifyListeners();
  }
}
