import 'package:flutter/material.dart';

import 'app_colors.dart';

class MainBottomNavigation extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const MainBottomNavigation({
    required this.selectedIndex,
    required this.onTap,
    super.key,
  });

  static const _items = [
    (Icons.home_rounded, 'Beranda'),
    (Icons.inventory_2_outlined, 'Inventaris'),
    (Icons.restaurant_menu_outlined, 'Resep'),
    (Icons.calendar_month_outlined, 'Planner'),
    (Icons.person_outline_rounded, 'Akun'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.fromLTRB(12, 5, 12, 5),
      decoration: const BoxDecoration(
        color: Color(0xFFFCFBF7),
        border: Border(top: BorderSide(color: Color(0xFFEAE8E0))),
      ),
      child: Row(
        children: List.generate(_items.length, (index) {
          final item = _items[index];
          final selected = index == selectedIndex;
          return Expanded(
            child: InkWell(
              key: ValueKey('main-navigation-$index'),
              onTap: () => onTap(index),
              borderRadius: BorderRadius.circular(12),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                margin: const EdgeInsets.symmetric(horizontal: 2),
                decoration: BoxDecoration(
                  color: selected ? AppColors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      item.$1,
                      size: 18,
                      color: selected ? Colors.white : AppColors.mutedText,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.$2,
                      maxLines: 1,
                      style: TextStyle(
                        color: selected ? Colors.white : AppColors.mutedText,
                        fontSize: 8,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
