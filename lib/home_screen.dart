import 'package:flutter/material.dart';

import 'account_screen.dart';
import 'app_colors.dart';
import 'bottom_navigation.dart';
import 'inventory_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _foods = [
    _FoodItem(
      name: 'Tomat',
      quantity: '3 pcs',
      expiry: '5 hari lagi',
      image: 'assets/images/onboard_foods.jpg',
      alignment: Alignment(0.65, -0.5),
      statusColor: Color(0xFFE8F0DE),
    ),
    _FoodItem(
      name: 'Telur',
      quantity: '6 pcs',
      expiry: '7 hari lagi',
      image: 'assets/images/onboard_eggs.jpg',
      alignment: Alignment.center,
      statusColor: Color(0xFFE8F0DE),
    ),
    _FoodItem(
      name: 'Brokoli',
      quantity: '1 batang',
      expiry: '3 hari lagi',
      image: 'assets/images/onboard_foods.jpg',
      alignment: Alignment(0.7, 0.8),
      statusColor: Color(0xFFFFF0D8),
    ),
    _FoodItem(
      name: 'Salmon',
      quantity: '250 g',
      expiry: '2 hari lagi',
      image: 'assets/images/salmon_thumb.jpg',
      alignment: Alignment.center,
      statusColor: Color(0xFFF8E5E0),
    ),
  ];

  String _searchQuery = '';

  List<_FoodItem> get _visibleFoods {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return _foods;
    return _foods
        .where((food) => food.name.toLowerCase().contains(query))
        .toList();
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

  void _openInventory({bool openAddOnStart = false}) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => InventoryScreen(openAddOnStart: openAddOnStart),
      ),
    );
  }

  void _openAccount() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AccountScreen(
          onHome: () => Navigator.of(context).pop(),
          onInventory: () {
            Navigator.of(context).pop();
            _openInventory();
          },
          onAbout: _showPhotoCredits,
        ),
      ),
    );
  }

  void _showPhotoCredits() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: AppColors.background,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Tentang Freeze Reminder',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Foto salmon: Famartin, “Blackened Cajun Salmon”, '
                'Wikimedia Commons, CC BY-SA 4.0.',
                style: TextStyle(color: AppColors.mutedText, height: 1.45),
              ),
              const SizedBox(height: 5),
              const SelectableText(
                'https://commons.wikimedia.org/wiki/File:2022-01-29_20_53_20_'
                'Blackened_Cajun_Salmon_(6_oz._blackened_and_grilled_salmon_'
                'fillet_with_garlic_mashed_potatoes_and_steamed_broccoli)_at_'
                'the_Applebee%27s_in_Fair_Lakes,_Fairfax_County,_Virginia.jpg',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 12,
                  decoration: TextDecoration.underline,
                ),
              ),
              const SizedBox(height: 4),
              const SelectableText(
                'https://creativecommons.org/licenses/by-sa/4.0/',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 12,
                  decoration: TextDecoration.underline,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final foods = _visibleFoods;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _DashboardHeader(
                      onNotifications: () =>
                          _showMessage('Kamu tidak memiliki notifikasi baru.'),
                      onProfile: _openAccount,
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _SearchField(
                            onChanged: (value) {
                              setState(() => _searchQuery = value);
                            },
                            onScan: () => _showMessage(
                              'Fitur pindai bahan akan segera tersedia.',
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Row(
                            children: [
                              Expanded(
                                child: _SummaryCard(
                                  icon: Icons.kitchen_outlined,
                                  value: '12',
                                  label: 'Total Bahan',
                                  color: Color(0xFFE9EFDF),
                                  iconColor: AppColors.primary,
                                ),
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                child: _SummaryCard(
                                  icon: Icons.notifications_none_rounded,
                                  value: '3',
                                  label: 'Hampir\nKedaluwarsa',
                                  color: Color(0xFFFFF0D8),
                                  iconColor: Color(0xFFB77C17),
                                ),
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                child: _SummaryCard(
                                  icon: Icons.inventory_2_outlined,
                                  value: '1',
                                  label: 'Sudah\nKedaluwarsa',
                                  color: Color(0xFFF6E5E0),
                                  iconColor: Color(0xFF9D5141),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          _RecipeBanner(
                            onTap: () => _showMessage(
                              'Rekomendasi resep akan segera tersedia.',
                            ),
                          ),
                          const SizedBox(height: 18),
                          Row(
                            children: [
                              const Expanded(
                                child: Text(
                                  'Bahan di Kulkas',
                                  style: TextStyle(
                                    color: AppColors.text,
                                    fontFamily: 'serif',
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: _openInventory,
                                style: TextButton.styleFrom(
                                  foregroundColor: AppColors.primary,
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero,
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: const Row(
                                  children: [
                                    Text(
                                      'Lihat Semua',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(width: 3),
                                    Icon(Icons.arrow_forward, size: 13),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 9),
                          if (foods.isEmpty)
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 30),
                              child: Text(
                                'Bahan tidak ditemukan.',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: AppColors.mutedText),
                              ),
                            )
                          else
                            LayoutBuilder(
                              builder: (context, constraints) {
                                final cardWidth =
                                    (constraints.maxWidth - 18) / 4;
                                return SizedBox(
                                  height: 145,
                                  child: ListView.separated(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: foods.length,
                                    separatorBuilder: (_, itemIndex) =>
                                        const SizedBox(width: 6),
                                    itemBuilder: (context, index) => SizedBox(
                                      width: cardWidth,
                                      child: _FoodCard(food: foods[index]),
                                    ),
                                  ),
                                );
                              },
                            ),
                          const SizedBox(height: 12),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: MainBottomNavigation(
          selectedIndex: 0,
          onTap: (index) {
            if (index == 1) {
              _openInventory();
            } else if (index == 4) {
              _openAccount();
            } else if (index != 0) {
              _showMessage('Menu ini akan segera tersedia.');
            }
          },
        ),
      ),
      floatingActionButton: InventoryAddFab(
        key: const ValueKey('home-inventory-add'),
        onPressed: () => _openInventory(openAddOnStart: true),
      ),
    );
  }
}

class _DashboardHeader extends StatelessWidget {
  final VoidCallback onNotifications;
  final VoidCallback onProfile;

  const _DashboardHeader({
    required this.onNotifications,
    required this.onProfile,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 164,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/onboard_foods.jpg',
            fit: BoxFit.cover,
            alignment: const Alignment(0.85, -0.5),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  Color(0xFFF7F8EF),
                  Color(0xE6F7F8EF),
                  Color(0xA6F7F8EF),
                  Color(0x30F7F8EF),
                ],
                stops: [0, 0.42, 0.72, 1],
              ),
            ),
          ),
          const Align(
            alignment: Alignment.bottomCenter,
            child: SizedBox(
              height: 42,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0x00F7F8EF), AppColors.background],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.kitchen_outlined,
                      color: AppColors.primary,
                      size: 25,
                    ),
                    const SizedBox(width: 7),
                    const Expanded(
                      child: Text(
                        'Freeze\nReminder',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 11,
                          height: 1,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    _HeaderAction(
                      icon: Icons.notifications_none_rounded,
                      onTap: onNotifications,
                      showDot: true,
                    ),
                    const SizedBox(width: 8),
                    _HeaderAction(
                      icon: Icons.person_outline_rounded,
                      onTap: onProfile,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Selamat Pagi,\n',
                        style: TextStyle(
                          color: Color(0xFF59645A),
                          fontFamily: 'serif',
                          fontSize: 18,
                          height: 1.1,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      TextSpan(
                        text: 'Diyah',
                        style: TextStyle(
                          color: AppColors.text,
                          fontFamily: 'serif',
                          fontSize: 22,
                          height: 1.05,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 3),
                const Text(
                  'Yuk, kelola stok makananmu\nagar tidak ada yang terbuang.',
                  style: TextStyle(
                    color: AppColors.mutedText,
                    fontSize: 11,
                    height: 1.25,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderAction extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool showDot;

  const _HeaderAction({
    required this.icon,
    required this.onTap,
    this.showDot = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        width: 34,
        height: 34,
        child: Stack(
          alignment: Alignment.center,
          children: [
            const DecoratedBox(
              decoration: BoxDecoration(
                color: Color(0xCCFFFFFF),
                shape: BoxShape.circle,
              ),
              child: SizedBox(width: 34, height: 34),
            ),
            Icon(icon, size: 19, color: AppColors.text),
            if (showDot)
              Positioned(
                top: 4,
                right: 4,
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: Color(0xFFC64F38),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  final ValueChanged<String> onChanged;
  final VoidCallback onScan;

  const _SearchField({required this.onChanged, required this.onScan});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: const Color(0xFFFEFDFA),
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        onChanged: onChanged,
        textInputAction: TextInputAction.search,
        style: const TextStyle(fontSize: 12, color: AppColors.text),
        decoration: InputDecoration(
          hintText: 'Cari bahan makanan atau resep...',
          hintStyle: const TextStyle(
            color: Color(0xFF747A73),
            fontSize: 11,
          ),
          prefixIcon: const Icon(
            Icons.search,
            size: 19,
            color: AppColors.text,
          ),
          suffixIcon: IconButton(
            onPressed: onScan,
            tooltip: 'Pindai bahan',
            icon: const Icon(
              Icons.document_scanner_outlined,
              size: 18,
              color: AppColors.primary,
            ),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;
  final Color iconColor;

  const _SummaryCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 85,
      padding: const EdgeInsets.fromLTRB(10, 8, 8, 7),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xCCFFFFFF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 17, color: iconColor),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.text,
              fontSize: 17,
              height: 1,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 2),
          Expanded(
            child: Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.mutedText,
                fontSize: 9,
                height: 1.1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecipeBanner extends StatelessWidget {
  final VoidCallback onTap;

  const _RecipeBanner({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: SizedBox(
        height: 128,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/onboard_recipe.jpg',
              fit: BoxFit.cover,
              alignment: const Alignment(0.7, 0),
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Color(0xEC29452D),
                    Color(0xC829452D),
                    Color(0x1229452D),
                  ],
                  stops: [0, 0.58, 1],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 13, 12, 12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: SizedBox(
                  width: 195,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Punya bahan yang hampir kedaluwarsa?',
                        maxLines: 2,
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: 'serif',
                          fontSize: 14,
                          height: 1.05,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        'Temukan resep dari bahan yang perlu segera digunakan.',
                        maxLines: 2,
                        style: TextStyle(
                          color: Color(0xFFE5E9DF),
                          fontSize: 9,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: onTap,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 11,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF7F8EF),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Lihat Resep',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              SizedBox(width: 5),
                              Icon(
                                Icons.arrow_forward,
                                size: 12,
                                color: AppColors.primary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FoodItem {
  final String name;
  final String quantity;
  final String expiry;
  final String image;
  final Alignment alignment;
  final Color statusColor;

  const _FoodItem({
    required this.name,
    required this.quantity,
    required this.expiry,
    required this.image,
    required this.alignment,
    required this.statusColor,
  });
}

class _FoodCard extends StatelessWidget {
  final _FoodItem food;

  const _FoodCard({required this.food});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        color: const Color(0xFFFEFDFA),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFEAE7DE)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 7,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(9),
              child: SizedBox(
                width: double.infinity,
                child: Image.asset(
                  food.image,
                  fit: BoxFit.cover,
                  alignment: food.alignment,
                ),
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            food.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.text,
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            food.quantity,
            maxLines: 1,
            style: const TextStyle(
              color: AppColors.mutedText,
              fontSize: 8,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 3),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: food.statusColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              food.expiry,
              maxLines: 1,
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 7.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
