import 'package:flutter/material.dart';

import 'account_screen.dart';
import 'add_food_screen.dart';
import 'app_colors.dart';
import 'bottom_navigation.dart';
import 'home_screen.dart';
import 'models/food_item.dart';
import 'models/new_food_entry.dart';
import 'viewmodels/inventory_view_model.dart';

class InventoryAddFab extends StatelessWidget {
  final VoidCallback onPressed;

  const InventoryAddFab({required this.onPressed, super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed,
      tooltip: 'Tambah bahan',
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      elevation: 4,
      child: const Icon(Icons.add, size: 28),
    );
  }
}

class InventoryScreen extends StatefulWidget {
  final bool openAddOnStart;

  const InventoryScreen({
    this.openAddOnStart = false,
    super.key,
  });

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  final _searchController = TextEditingController();
  late final InventoryViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = InventoryViewModel();
    _viewModel.addListener(_onViewModelChanged);
    if (widget.openAddOnStart) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _addFood();
      });
    }
  }

  @override
  void dispose() {
    _viewModel.removeListener(_onViewModelChanged);
    _viewModel.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onViewModelChanged() {
    if (mounted) setState(() {});
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  Future<void> _showSortOptions() async {
    final sortByName = await showModalBottomSheet<bool>(
      context: context,
      showDragHandle: true,
      backgroundColor: AppColors.background,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ListTile(
              title: Text(
                'Urutkan bahan',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.calendar_today_outlined),
              title: const Text('Tanggal kedaluwarsa'),
              trailing: _viewModel.sortByName ? null : const Icon(Icons.check),
              onTap: () => Navigator.pop(context, false),
            ),
            ListTile(
              leading: const Icon(Icons.sort_by_alpha),
              title: const Text('Nama bahan'),
              trailing: _viewModel.sortByName ? const Icon(Icons.check) : null,
              onTap: () => Navigator.pop(context, true),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
    if (sortByName != null) {
      _viewModel.setSortByName(sortByName);
    }
  }

  Future<void> _addFood() async {
    final entry = await Navigator.of(context).push<NewFoodEntry>(
      MaterialPageRoute<NewFoodEntry>(
        builder: (_) => const AddFoodScreen(),
      ),
    );
    if (!mounted || entry == null) return;

    _viewModel.addFood(entry);
    _searchController.clear();
  }

  void _onNavigationTap(int index) {
    if (index == 1) return;
    if (index == 4) {
      _openAccount();
      return;
    }
    if (index == 0) {
      if (Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      } else {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
        );
      }
      return;
    }
    _showMessage('Menu ini akan segera tersedia.');
  }

  void _openAccount() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AccountScreen(
          onHome: () => Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
            (_) => false,
          ),
          onInventory: () => Navigator.of(context).maybePop(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final foods = _viewModel.foods;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 7, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _InventoryHeader(
                    onNotifications: () =>
                        _showMessage('Kamu tidak memiliki notifikasi baru.'),
                    onProfile: _openAccount,
                  ),
                  const SizedBox(height: 7),
                  const Text(
                    'Inventaris',
                    style: TextStyle(
                      color: AppColors.text,
                      fontFamily: 'serif',
                      fontSize: 28,
                      height: 1.05,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 3),
                  const Text(
                    'Kelola dan pantau semua bahan makananmu.',
                    style: TextStyle(
                      color: AppColors.mutedText,
                      fontSize: 10,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const _InventorySummary(),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _InventorySearchField(
                          controller: _searchController,
                          onChanged: _viewModel.setQuery,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Material(
                        color: const Color(0xFFFEFDFA),
                        borderRadius: BorderRadius.circular(13),
                        child: InkWell(
                          onTap: _showSortOptions,
                          borderRadius: BorderRadius.circular(13),
                          child: const SizedBox(
                            width: 40,
                            height: 40,
                            child: Icon(
                              Icons.tune_rounded,
                              color: AppColors.text,
                              size: 19,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  _InventoryCategories(
                    selected: _viewModel.category,
                    onSelected: _viewModel.setCategory,
                  ),
                  const SizedBox(height: 9),
                  _InventoryStatusFilters(
                    counts: {
                      FoodStatus.fresh:
                          _viewModel.statusCount(FoodStatus.fresh),
                      FoodStatus.expiring:
                          _viewModel.statusCount(FoodStatus.expiring),
                      FoodStatus.expired:
                          _viewModel.statusCount(FoodStatus.expired),
                    },
                    selected: _viewModel.statusFilter,
                    onSelected: (value) {
                      if (value != null) _viewModel.toggleStatus(value);
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: foods.isEmpty
                  ? const Center(
                      child: Text(
                        'Bahan tidak ditemukan.',
                        style: TextStyle(color: AppColors.mutedText),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 3, 20, 12),
                      itemCount: foods.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 6),
                      itemBuilder: (context, index) => _InventoryFoodCard(
                        food: foods[index],
                        onRemove: () => _viewModel.removeFood(foods[index]),
                      ),
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: MainBottomNavigation(
          selectedIndex: 1,
          onTap: _onNavigationTap,
        ),
      ),
      floatingActionButton: InventoryAddFab(
        onPressed: _addFood,
      ),
    );
  }
}

class _InventoryHeader extends StatelessWidget {
  final VoidCallback onNotifications;
  final VoidCallback onProfile;

  const _InventoryHeader({
    required this.onNotifications,
    required this.onProfile,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 39,
      child: Row(
        children: [
          const Icon(Icons.kitchen_outlined,
              color: AppColors.primary, size: 23),
          const SizedBox(width: 6),
          const Expanded(
            child: Text(
              'Freeze\nReminder',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 10,
                height: 0.95,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          _InventoryHeaderAction(
            icon: Icons.notifications_none_rounded,
            onTap: onNotifications,
          ),
          const SizedBox(width: 8),
          _InventoryHeaderAction(
            icon: Icons.person_outline_rounded,
            onTap: onProfile,
          ),
        ],
      ),
    );
  }
}

class _InventoryHeaderAction extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _InventoryHeaderAction({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFFEFDFA),
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 32,
          height: 32,
          child: Icon(icon, size: 18, color: AppColors.text),
        ),
      ),
    );
  }
}

class _InventorySummary extends StatelessWidget {
  const _InventorySummary();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFE6ECD8),
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Row(
        children: [
          Icon(Icons.kitchen_outlined, size: 23, color: AppColors.primary),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '12 Bahan Makanan',
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Di kulkas, freezer, dan pantry',
                  style: TextStyle(
                    color: AppColors.mutedText,
                    fontSize: 9,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, size: 20, color: AppColors.primary),
        ],
      ),
    );
  }
}

class _InventorySearchField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const _InventorySearchField({
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: const Color(0xFFFEFDFA),
        borderRadius: BorderRadius.circular(13),
        boxShadow: const [
          BoxShadow(
            color: Color(0x10000000),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: const TextStyle(fontSize: 10, color: AppColors.text),
        decoration: const InputDecoration(
          prefixIcon: Icon(Icons.search, size: 18, color: AppColors.text),
          hintText: 'Cari bahan makanan...',
          hintStyle: TextStyle(fontSize: 10, color: AppColors.mutedText),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 11),
        ),
      ),
    );
  }
}

class _InventoryCategories extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onSelected;

  const _InventoryCategories({
    required this.selected,
    required this.onSelected,
  });

  static const _categories = [
    ('Semua', Icons.apps_rounded),
    ('Kulkas', Icons.kitchen_outlined),
    ('Freezer', Icons.ac_unit),
    ('Lemari', Icons.inventory_2_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: _categories.map((category) {
        final active = selected == category.$1;
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Material(
              color: active ? AppColors.primary : const Color(0xFFEDEDE4),
              borderRadius: BorderRadius.circular(18),
              child: InkWell(
                onTap: () => onSelected(category.$1),
                borderRadius: BorderRadius.circular(18),
                child: SizedBox(
                  height: 30,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (category.$1 != 'Semua') ...[
                        Icon(
                          category.$2,
                          size: 13,
                          color: active ? Colors.white : AppColors.text,
                        ),
                        const SizedBox(width: 4),
                      ],
                      Text(
                        category.$1,
                        maxLines: 1,
                        style: TextStyle(
                          color: active ? Colors.white : AppColors.text,
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _InventoryStatusFilters extends StatelessWidget {
  final Map<FoodStatus, int> counts;
  final FoodStatus? selected;
  final ValueChanged<FoodStatus?> onSelected;

  const _InventoryStatusFilters({
    required this.counts,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _StatusChip(
            label: 'Semua',
            count: counts.values.fold(0, (total, count) => total + count),
            color: AppColors.primary,
            selected: selected == null,
            onTap: () => onSelected(null),
          ),
          const SizedBox(width: 5),
          _StatusChip(
            label: 'Segar',
            count: counts[FoodStatus.fresh] ?? 0,
            color: const Color(0xFF658B4F),
            selected: selected == FoodStatus.fresh,
            onTap: () => onSelected(FoodStatus.fresh),
          ),
          const SizedBox(width: 5),
          _StatusChip(
            label: 'Hampir Kedaluwarsa',
            count: counts[FoodStatus.expiring] ?? 0,
            color: const Color(0xFFF0B82D),
            selected: selected == FoodStatus.expiring,
            onTap: () => onSelected(FoodStatus.expiring),
          ),
          const SizedBox(width: 5),
          _StatusChip(
            label: 'Kedaluwarsa',
            count: counts[FoodStatus.expired] ?? 0,
            color: const Color(0xFFE67E7E),
            selected: selected == FoodStatus.expired,
            onTap: () => onSelected(FoodStatus.expired),
          ),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String label;
  final int count;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const _StatusChip({
    required this.label,
    required this.count,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? const Color(0xFFE8EDDF) : const Color(0xFFFEFDFA),
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              const SizedBox(width: 4),
              Text(
                '$label ($count)',
                style: const TextStyle(
                  color: AppColors.text,
                  fontSize: 8,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InventoryFoodCard extends StatelessWidget {
  final FoodItem food;
  final VoidCallback onRemove;

  const _InventoryFoodCard({
    required this.food,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final statusColor = switch (food.status) {
      FoodStatus.fresh => const Color(0xFFE6EDD8),
      FoodStatus.expiring => const Color(0xFFFFEDC5),
      FoodStatus.expired => const Color(0xFFF9E0E0),
    };
    final statusLabel = switch (food.status) {
      FoodStatus.fresh => 'Segar',
      FoodStatus.expiring => 'Hampir Kedaluwarsa',
      FoodStatus.expired => 'Kedaluwarsa',
    };

    return Container(
      height: 62,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFFEFDFA),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFEAE7DE)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0C000000),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: SizedBox(
              width: 64,
              height: double.infinity,
              child: Image.asset(
                food.image,
                fit: BoxFit.cover,
                alignment: food.imageAlignment,
              ),
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            flex: 5,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  food.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.text,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  food.quantity.isEmpty
                      ? '${food.category}  ·  ${food.storage}  ·  '
                          '${food.shelfLifeDays} hari'
                      : '${food.quantity}  ·  ${food.storage}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.mutedText,
                    fontSize: 8,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today_outlined,
                      size: 10,
                      color: AppColors.mutedText,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      food.expiryDate,
                      style: const TextStyle(
                        color: AppColors.text,
                        fontSize: 8,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            flex: 4,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    statusLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.text,
                      fontSize: 7,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  food.remaining,
                  maxLines: 1,
                  style: TextStyle(
                    color: food.status == FoodStatus.expiring
                        ? const Color(0xFFB77C17)
                        : AppColors.primary,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          PopupMenuButton<String>(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 130),
            icon: const Icon(Icons.more_vert,
                size: 17, color: AppColors.mutedText),
            onSelected: (value) {
              if (value == 'edit') {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Pengubahan bahan akan segera tersedia.'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              } else if (value == 'remove') {
                onRemove();
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'edit', child: Text('Ubah bahan')),
              PopupMenuItem(value: 'remove', child: Text('Hapus bahan')),
            ],
          ),
        ],
      ),
    );
  }
}
