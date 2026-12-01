import 'package:flutter_test/flutter_test.dart';
import 'package:freeze_reminder/models/food_item.dart';
import 'package:freeze_reminder/models/new_food_entry.dart';
import 'package:freeze_reminder/viewmodels/inventory_view_model.dart';

void main() {
  test('inventory filters and sorts foods', () {
    final viewModel = InventoryViewModel();

    viewModel.setQuery('salmon');
    expect(viewModel.foods, hasLength(1));
    expect(viewModel.foods.single.name, 'Salmon');

    viewModel.setQuery('');
    viewModel.setCategory('Freezer');
    expect(viewModel.foods, hasLength(1));
    expect(viewModel.foods.single.name, 'Salmon');
  });

  test('inventory adds and removes a food through the view model', () {
    final viewModel = InventoryViewModel();
    viewModel.addFood(
      NewFoodEntry(
        name: 'Dada Ayam',
        category: 'Daging',
        storage: 'Kulkas',
        savedAt: DateTime(2026, 12, 1),
        shelfLifeDays: 4,
        expiryDate: DateTime(2026, 12, 5),
      ),
    );

    expect(viewModel.foods.first.name, 'Dada Ayam');
    final added = viewModel.foods.first;
    viewModel.removeFood(added);
    expect(
      viewModel.foods.where((food) => food.name == 'Dada Ayam'),
      isEmpty,
    );
  });

  test('status filter returns matching inventory items', () {
    final viewModel = InventoryViewModel();

    viewModel.toggleStatus(FoodStatus.expiring);
    expect(viewModel.foods, isNotEmpty);
    expect(
      viewModel.foods.every((food) => food.status == FoodStatus.expiring),
      isTrue,
    );
  });
}
