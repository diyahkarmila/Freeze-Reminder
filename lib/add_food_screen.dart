import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'models/new_food_entry.dart';
import 'repositories/shelf_life_repository.dart';

String formatFoodDate(DateTime date) {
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

class AddFoodScreen extends StatefulWidget {
  const AddFoodScreen({super.key});

  @override
  State<AddFoodScreen> createState() => _AddFoodScreenState();
}

class _AddFoodScreenState extends State<AddFoodScreen> {
  static const _categories = ['Daging', 'Ikan', 'Sayur', 'Telur', 'Bumbu'];
  static const _storages = [
    ('Kulkas', Icons.kitchen_outlined),
    ('Freezer', Icons.ac_unit),
    ('Lemari', Icons.inventory_2_outlined),
  ];

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  String? _selectedCategory;
  String? _selectedStorage;
  DateTime? _savedAt;
  bool _showStorageError = false;
  bool _showDateError = false;

  int? get _shelfLifeDays {
    final category = _selectedCategory;
    final storage = _selectedStorage;
    if (_nameController.text.trim().isEmpty ||
        category == null ||
        storage == null) {
      return null;
    }
    return ShelfLifeRepository.lookup(category, storage);
  }

  DateTime? get _expiryDate {
    final savedAt = _savedAt;
    final days = _shelfLifeDays;
    if (savedAt == null || days == null) return null;
    return DateUtils.dateOnly(savedAt.add(Duration(days: days)));
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: _savedAt ?? today,
      firstDate: DateTime(today.year - 10),
      lastDate: today,
      helpText: 'Pilih tanggal masuk atau simpan',
      cancelText: 'Batal',
      confirmText: 'Pilih',
    );
    if (selectedDate != null) {
      setState(() {
        _savedAt = DateUtils.dateOnly(selectedDate);
        _showDateError = false;
      });
    }
  }

  void _save() {
    final formIsValid = _formKey.currentState!.validate();
    final hasStorage = _selectedStorage != null;
    final hasDate = _savedAt != null;
    setState(() {
      _showStorageError = !hasStorage;
      _showDateError = !hasDate;
    });

    if (!formIsValid || !hasStorage || !hasDate) return;
    final shelfLifeDays = _shelfLifeDays;
    final savedAt = _savedAt;
    if (shelfLifeDays == null || savedAt == null) {
      _showMessage(
        'Estimasi masa simpan untuk bahan dan lokasi ini belum tersedia.',
      );
      return;
    }

    Navigator.of(context).pop(
      NewFoodEntry(
        name: _nameController.text.trim(),
        category: _selectedCategory!,
        storage: _selectedStorage!,
        savedAt: savedAt,
        shelfLifeDays: shelfLifeDays,
        expiryDate: DateUtils.dateOnly(
          savedAt.add(Duration(days: shelfLifeDays)),
        ),
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  void _showPhotoUnavailable() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Fitur tambah foto belum tersedia.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final expiryDate = _expiryDate;
    final shelfLifeDays = _shelfLifeDays;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 4, 20, 0),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: 'Kembali',
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: const Icon(Icons.arrow_back_ios_new, size: 19),
                    ),
                    const Expanded(
                      child: Text(
                        'Tambah Bahan',
                        style: TextStyle(
                          color: AppColors.text,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Isi data bahan makanan. Estimasi masa simpan dan '
                        'tanggal kedaluwarsa akan dihitung otomatis oleh sistem.',
                        style: TextStyle(
                          color: AppColors.mutedText,
                          fontSize: 12,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Center(
                        child: InkWell(
                          onTap: _showPhotoUnavailable,
                          borderRadius: BorderRadius.circular(14),
                          child: CustomPaint(
                            painter: _DashedBorderPainter(),
                            child: SizedBox(
                              width: 126,
                              height: 86,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(
                                    Icons.add_a_photo_outlined,
                                    color: AppColors.primary,
                                    size: 26,
                                  ),
                                  SizedBox(height: 5),
                                  Text(
                                    'Tambah Foto\n(Opsional)',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: AppColors.text,
                                      fontSize: 10,
                                      height: 1.2,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      const _FieldLabel('Nama Bahan'),
                      const SizedBox(height: 5),
                      TextFormField(
                        key: const ValueKey('food-name-field'),
                        controller: _nameController,
                        textCapitalization: TextCapitalization.sentences,
                        textInputAction: TextInputAction.next,
                        onChanged: (_) => setState(() {}),
                        decoration: _fieldDecoration(
                          hint: 'Contoh: Ayam, Wortel, Bawang',
                          icon: Icons.sell_outlined,
                        ),
                        validator: (value) =>
                            value == null || value.trim().isEmpty
                                ? 'Nama bahan wajib diisi'
                                : null,
                      ),
                      const SizedBox(height: 10),
                      const _FieldLabel('Kategori'),
                      const SizedBox(height: 5),
                      DropdownButtonFormField<String>(
                        key: const ValueKey('food-category-field'),
                        initialValue: _selectedCategory,
                        decoration: _fieldDecoration(
                          hint: 'Pilih kategori',
                          icon: Icons.grid_view_rounded,
                        ),
                        items: _categories
                            .map(
                              (category) => DropdownMenuItem(
                                value: category,
                                child: Text(category),
                              ),
                            )
                            .toList(),
                        onChanged: (value) => setState(
                          () => _selectedCategory = value,
                        ),
                        validator: (value) =>
                            value == null ? 'Kategori wajib dipilih' : null,
                      ),
                      const SizedBox(height: 10),
                      const _FieldLabel('Lokasi Penyimpanan'),
                      const SizedBox(height: 6),
                      Row(
                        children: _storages.map((storage) {
                          final selected = _selectedStorage == storage.$1;
                          return Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(
                                right: storage == _storages.last ? 0 : 6,
                              ),
                              child: _StorageOption(
                                key: ValueKey('storage-${storage.$1}'),
                                label: storage.$1,
                                icon: storage.$2,
                                selected: selected,
                                onTap: () => setState(() {
                                  _selectedStorage = storage.$1;
                                  _showStorageError = false;
                                }),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      if (_showStorageError)
                        const _InlineError('Lokasi penyimpanan wajib dipilih'),
                      const SizedBox(height: 10),
                      const _FieldLabel('Tanggal Masuk / Simpan'),
                      const SizedBox(height: 5),
                      InkWell(
                        key: const ValueKey('food-saved-date-picker'),
                        onTap: _selectDate,
                        borderRadius: BorderRadius.circular(13),
                        child: InputDecorator(
                          decoration: _fieldDecoration(
                            hint: 'Pilih tanggal',
                            icon: Icons.calendar_today_outlined,
                          ).copyWith(
                            errorText: _showDateError
                                ? 'Tanggal masuk wajib dipilih'
                                : null,
                          ),
                          child: Text(
                            _savedAt == null
                                ? 'Pilih tanggal'
                                : formatFoodDate(_savedAt!),
                            style: TextStyle(
                              color: _savedAt == null
                                  ? AppColors.mutedText
                                  : AppColors.text,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      if (shelfLifeDays != null && expiryDate != null) ...[
                        _EstimateCard(
                          icon: Icons.access_time_rounded,
                          title: 'Estimasi Masa Simpan',
                          value: '$shelfLifeDays hari',
                        ),
                        const SizedBox(height: 8),
                        _EstimateCard(
                          icon: Icons.calendar_month_outlined,
                          title: 'Tanggal Kedaluwarsa',
                          value: formatFoodDate(expiryDate),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Estimasi berdasarkan data awal aplikasi. Masa simpan '
                          'dapat berbeda sesuai kondisi bahan dan kemasan.',
                          style: TextStyle(
                            color: AppColors.mutedText,
                            fontSize: 10,
                            height: 1.35,
                          ),
                        ),
                      ] else if (_selectedCategory != null &&
                          _selectedStorage != null &&
                          ShelfLifeRepository.lookup(
                                _selectedCategory!,
                                _selectedStorage!,
                              ) ==
                              null) ...[
                        const _EstimateNotice(
                          text: 'Data masa simpan untuk kombinasi kategori dan '
                              'lokasi ini belum tersedia.',
                        ),
                      ] else
                        const _EstimateNotice(
                          text: 'Masa simpan dan tanggal kedaluwarsa akan '
                              'ditampilkan setelah nama, kategori, lokasi, '
                              'dan tanggal diisi.',
                        ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 48,
                        child: FilledButton(
                          key: const ValueKey('save-food-button'),
                          onPressed: _save,
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Text(
                            'Simpan Bahan',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

InputDecoration _fieldDecoration({
  required String hint,
  required IconData icon,
}) {
  return InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(color: AppColors.mutedText, fontSize: 12),
    prefixIcon: Icon(icon, size: 17, color: AppColors.text),
    prefixIconConstraints: const BoxConstraints(minWidth: 42),
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    isDense: true,
    filled: true,
    fillColor: const Color(0xFFFCFBF7),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(13),
      borderSide: const BorderSide(color: Color(0xFFDFDED7)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(13),
      borderSide: const BorderSide(color: AppColors.primary, width: 1.2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(13),
      borderSide: const BorderSide(color: Color(0xFFB63B32)),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(13),
      borderSide: const BorderSide(color: Color(0xFFB63B32), width: 1.2),
    ),
  );
}

class _FieldLabel extends StatelessWidget {
  final String label;

  const _FieldLabel(this.label);

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        style: const TextStyle(
          color: AppColors.text,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
        children: [
          TextSpan(text: label),
          const TextSpan(
            text: ' *',
            style: TextStyle(color: Color(0xFFB63B32)),
          ),
        ],
      ),
    );
  }
}

class _StorageOption extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _StorageOption({
    super.key,
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.primary : const Color(0xFFFCFBF7),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          height: 38,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? AppColors.primary : const Color(0xFFDFDED7),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 15,
                color: selected ? Colors.white : AppColors.text,
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: selected ? Colors.white : AppColors.text,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EstimateCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _EstimateCard({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF0E3),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 21),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.mutedText,
                    fontSize: 10,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFD8E5CE),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Otomatis',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 9,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EstimateNotice extends StatelessWidget {
  final String text;

  const _EstimateNotice({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF0E3),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.calendar_month_outlined,
            color: AppColors.primary,
            size: 19,
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: AppColors.mutedText,
                fontSize: 10,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InlineError extends StatelessWidget {
  final String message;

  const _InlineError(this.message);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 5, left: 8),
      child: Text(
        message,
        style: const TextStyle(color: Color(0xFFB63B32), fontSize: 11),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF9FC4A7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Offset.zero & size,
          const Radius.circular(14),
        ),
      );
    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final end = (distance + 4).clamp(0, metric.length).toDouble();
        canvas.drawPath(metric.extractPath(distance, end), paint);
        distance += 7;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) => false;
}
