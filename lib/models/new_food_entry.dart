class NewFoodEntry {
  final String name;
  final String category;
  final String storage;
  final DateTime savedAt;
  final int shelfLifeDays;
  final DateTime expiryDate;

  const NewFoodEntry({
    required this.name,
    required this.category,
    required this.storage,
    required this.savedAt,
    required this.shelfLifeDays,
    required this.expiryDate,
  });
}
