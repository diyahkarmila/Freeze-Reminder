class ShelfLifeRepository {
  static const _daysByCategoryAndStorage = <String, Map<String, int>>{
    'Daging': {'Kulkas': 4, 'Freezer': 90},
    'Ikan': {'Kulkas': 2, 'Freezer': 60},
    'Sayur': {'Kulkas': 7, 'Freezer': 30, 'Lemari': 3},
    'Telur': {'Kulkas': 28},
    'Bumbu': {'Kulkas': 14, 'Freezer': 30, 'Lemari': 90},
  };

  static int? lookup(String category, String storage) =>
      _daysByCategoryAndStorage[category]?[storage];

  static const categories = ['Daging', 'Ikan', 'Sayur', 'Telur', 'Bumbu'];
}
