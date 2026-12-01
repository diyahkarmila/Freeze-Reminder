# Freeze Reminder

Flutter application for monitoring saved food, expiry estimates, and storage locations.

## MVVM structure

- **Model:** `lib/models/food_item.dart` and `lib/models/new_food_entry.dart`
- **Repository:** `lib/repositories/food_repository.dart` and `lib/repositories/shelf_life_repository.dart`
- **ViewModel:** `lib/viewmodels/inventory_view_model.dart`
- **View:** widget files under `lib/`

The inventory ViewModel uses `ChangeNotifier`; the app is configured with `provider`.

## Run

```powershell
flutter pub get
flutter run
```

## Test

```powershell
flutter test
```

## Reflection

Penerapan MVVM pada Freeze Reminder membantu saya memahami pentingnya memisahkan tampilan, pengelolaan state, dan akses data. Model menyimpan bentuk data bahan makanan, sedangkan Repository menyediakan data awal, operasi CRUD inventaris, dan estimasi masa simpan. ViewModel mengelola filter, pengurutan, status kedaluwarsa, serta memberi tahu View ketika state berubah. View menampilkan data dan meneruskan interaksi pengguna. Tantangan utama saya adalah memindahkan logika dari widget yang sudah ada tanpa mengubah tampilan dan alur navigasi. Saya juga perlu menyesuaikan tipe data privat yang sebelumnya hanya digunakan di layar inventaris. Provider dan ChangeNotifier membuat pembaruan UI lebih teratur, sementara pengujian ViewModel dapat dilakukan tanpa membangun seluruh layar. Setelah perubahan, saya memeriksa analisis Dart dan menjalankan pengujian inventaris untuk memastikan fitur pencarian, filter, tambah, dan hapus bahan tetap berjalan.
