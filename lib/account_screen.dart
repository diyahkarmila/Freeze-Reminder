import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'bottom_navigation.dart';

class UserProfileData {
  final String name;
  final String email;
  final String phone;

  const UserProfileData({
    required this.name,
    required this.email,
    required this.phone,
  });
}

class AccountScreen extends StatefulWidget {
  final VoidCallback onHome;
  final VoidCallback onInventory;
  final VoidCallback? onAbout;

  const AccountScreen({
    required this.onHome,
    required this.onInventory,
    this.onAbout,
    super.key,
  });

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  UserProfileData _profile = const UserProfileData(
    name: 'Nama Pengguna',
    email: 'pengguna@email.com',
    phone: '',
  );

  Future<void> _openProfile() async {
    final profile = await Navigator.of(context).push<UserProfileData>(
      MaterialPageRoute<UserProfileData>(
        builder: (_) => ProfileScreen(profile: _profile),
      ),
    );
    if (profile != null && mounted) {
      setState(() => _profile = profile);
    }
  }

  void _openSettings() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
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

  Future<void> _confirmSignOut() async {
    final shouldSignOut = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Keluar dari akun?'),
        content: const Text('Kamu dapat masuk kembali kapan saja.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
    if (shouldSignOut == true && mounted) {
      _showMessage('Fitur keluar akun belum terhubung.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _AccountBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 17, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Akun Saya',
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 17),
                Material(
                  color: const Color(0xFFFCFBF7),
                  borderRadius: BorderRadius.circular(18),
                  child: InkWell(
                    onTap: _openProfile,
                    borderRadius: BorderRadius.circular(18),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          _ProfileAvatar(onEdit: _openProfile, size: 54),
                          const SizedBox(width: 13),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _profile.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: AppColors.text,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  _profile.email,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: AppColors.mutedText,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.chevron_right,
                            color: AppColors.mutedText,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                _AccountMenuCard(
                  items: [
                    _AccountMenuItem(
                      icon: Icons.person_outline,
                      title: 'Profil Saya',
                      onTap: _openProfile,
                    ),
                    _AccountMenuItem(
                      icon: Icons.settings_outlined,
                      title: 'Pengaturan',
                      onTap: _openSettings,
                    ),
                    _AccountMenuItem(
                      icon: Icons.notifications_none_outlined,
                      title: 'Notifikasi',
                      onTap: _openSettings,
                    ),
                    _AccountMenuItem(
                      icon: Icons.grid_view_outlined,
                      title: 'Kelola Kategori',
                      onTap: () =>
                          _showMessage('Kelola kategori belum tersedia.'),
                    ),
                    _AccountMenuItem(
                      icon: Icons.storage_outlined,
                      title: 'Data Masa Simpan',
                      onTap: () => _showMessage(
                        'Data masa simpan belum tersedia.',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _AccountMenuCard(
                  items: [
                    _AccountMenuItem(
                      icon: Icons.help_outline,
                      title: 'Bantuan & FAQ',
                      onTap: () => _showMessage('Bantuan belum tersedia.'),
                    ),
                    _AccountMenuItem(
                      icon: Icons.info_outline,
                      title: 'Tentang Freeze Reminder',
                      onTap: widget.onAbout ??
                          () => _showMessage(
                                'Freeze Reminder membantu mengelola bahan '
                                'makanan dan masa simpannya.',
                              ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                SizedBox(
                  height: 46,
                  child: OutlinedButton.icon(
                    onPressed: _confirmSignOut,
                    icon: const Icon(Icons.logout, size: 18),
                    label: const Text('Keluar'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFB63B32),
                      backgroundColor: const Color(0xFFFFE9E1),
                      side: BorderSide.none,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: MainBottomNavigation(
          selectedIndex: 4,
          onTap: (index) {
            if (index == 0) {
              widget.onHome();
            } else if (index == 1) {
              widget.onInventory();
            } else if (index != 4) {
              _showMessage('Menu ini akan segera tersedia.');
            }
          },
        ),
      ),
    );
  }
}

class ProfileScreen extends StatefulWidget {
  final UserProfileData profile;

  const ProfileScreen({required this.profile, super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.profile.name);
    _phoneController = TextEditingController(text: widget.profile.phone);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context).pop(
      UserProfileData(
        name: _nameController.text.trim(),
        email: widget.profile.email,
        phone: _phoneController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _AccountBackground(
        child: SafeArea(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              children: [
                _AccountPageHeader(title: 'Profil Saya'),
                const SizedBox(height: 18),
                Center(
                  child: _ProfileAvatar(
                    size: 92,
                    onEdit: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Ubah foto profil belum tersedia.'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                const _ProfileFieldLabel('Nama Lengkap'),
                const SizedBox(height: 6),
                TextFormField(
                  key: const ValueKey('profile-name'),
                  controller: _nameController,
                  textCapitalization: TextCapitalization.words,
                  decoration: _profileFieldDecoration(
                    icon: Icons.person_outline,
                  ),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Nama wajib diisi'
                      : null,
                ),
                const SizedBox(height: 14),
                const _ProfileFieldLabel('Email'),
                const SizedBox(height: 6),
                TextFormField(
                  initialValue: widget.profile.email,
                  readOnly: true,
                  keyboardType: TextInputType.emailAddress,
                  decoration: _profileFieldDecoration(
                    icon: Icons.mail_outline,
                    filled: true,
                  ),
                ),
                const SizedBox(height: 14),
                const _ProfileFieldLabel('Nomor HP'),
                const SizedBox(height: 6),
                TextFormField(
                  key: const ValueKey('profile-phone'),
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: _profileFieldDecoration(
                    icon: Icons.phone_outlined,
                    hint: 'Masukkan nomor HP',
                  ),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  height: 48,
                  child: FilledButton(
                    onPressed: _save,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      'Simpan Perubahan',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _expiryNotifications = true;
  bool _recipeRecommendations = true;
  bool _mealPlannerReminders = false;
  bool _darkMode = false;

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _AccountBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            children: [
              const _AccountPageHeader(title: 'Pengaturan'),
              const SizedBox(height: 20),
              const _SettingsSectionLabel('Preferensi Aplikasi'),
              _SettingsCard(
                children: [
                  _SettingsToggle(
                    icon: Icons.notifications_none_outlined,
                    title: 'Notifikasi Pengingat',
                    subtitle: 'Ingatkan saat bahan mendekati kedaluwarsa',
                    value: _expiryNotifications,
                    onChanged: (value) =>
                        setState(() => _expiryNotifications = value),
                  ),
                  _SettingsToggle(
                    icon: Icons.restaurant_menu_outlined,
                    title: 'Rekomendasi Resep',
                    subtitle: 'Tampilkan resep sesuai bahan yang tersedia',
                    value: _recipeRecommendations,
                    onChanged: (value) =>
                        setState(() => _recipeRecommendations = value),
                  ),
                  _SettingsToggle(
                    icon: Icons.calendar_month_outlined,
                    title: 'Pengingat Meal Planner',
                    subtitle: 'Ingatkan jadwal meal plan harian',
                    value: _mealPlannerReminders,
                    onChanged: (value) =>
                        setState(() => _mealPlannerReminders = value),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const _SettingsSectionLabel('Tampilan'),
              _SettingsCard(
                children: [
                  _SettingsToggle(
                    icon: Icons.dark_mode_outlined,
                    title: 'Mode Gelap',
                    value: _darkMode,
                    onChanged: (value) => setState(() => _darkMode = value),
                  ),
                  _SettingsAction(
                    icon: Icons.language,
                    title: 'Bahasa',
                    trailing: 'Bahasa Indonesia',
                    onTap: () => _showMessage(
                      'Pengaturan bahasa belum tersedia.',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const _SettingsSectionLabel('Lainnya'),
              _SettingsCard(
                children: [
                  _SettingsAction(
                    icon: Icons.storage_outlined,
                    title: 'Hapus Data Aplikasi',
                    onTap: () => _showMessage(
                      'Penghapusan data belum tersedia.',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AccountBackground extends StatelessWidget {
  final Widget child;

  const _AccountBackground({required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const ColoredBox(color: Color(0xFFFCFAF6)),
        const CustomPaint(painter: _AccountBackgroundPainter()),
        child,
      ],
    );
  }
}

class _AccountBackgroundPainter extends CustomPainter {
  const _AccountBackgroundPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final top = Path()
      ..moveTo(size.width * 0.63, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height * 0.16)
      ..cubicTo(
        size.width * 0.88,
        size.height * 0.12,
        size.width * 0.77,
        size.height * 0.06,
        size.width * 0.63,
        0,
      )
      ..close();
    canvas.drawPath(top, Paint()..color = const Color(0xFFE7EEDC));

    final bottom = Path()
      ..moveTo(0, size.height * 0.9)
      ..cubicTo(
        size.width * 0.17,
        size.height * 0.88,
        size.width * 0.23,
        size.height * 0.98,
        size.width * 0.42,
        size.height,
      )
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(bottom, Paint()..color = const Color(0xFFDDE9D4));
  }

  @override
  bool shouldRepaint(covariant _AccountBackgroundPainter oldDelegate) => false;
}

class _AccountMenuItem {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _AccountMenuItem({
    required this.icon,
    required this.title,
    required this.onTap,
  });
}

class _AccountMenuCard extends StatelessWidget {
  final List<_AccountMenuItem> items;

  const _AccountMenuCard({required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFCFBF7),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEDEBE4)),
      ),
      child: Column(
        children: [
          for (var index = 0; index < items.length; index++) ...[
            _AccountMenuRow(item: items[index]),
            if (index != items.length - 1)
              const Padding(
                padding: EdgeInsets.only(left: 48),
                child: Divider(height: 1, color: Color(0xFFEAE8E0)),
              ),
          ],
        ],
      ),
    );
  }
}

class _AccountMenuRow extends StatelessWidget {
  final _AccountMenuItem item;

  const _AccountMenuRow({required this.item});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: item.onTap,
        borderRadius: BorderRadius.circular(14),
        child: SizedBox(
          height: 39,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            child: Row(
              children: [
                Icon(item.icon, color: AppColors.primary, size: 19),
                const SizedBox(width: 13),
                Expanded(
                  child: Text(
                    item.title,
                    style: const TextStyle(
                      color: AppColors.text,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const Icon(
                  Icons.chevron_right,
                  color: AppColors.mutedText,
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  final double size;
  final VoidCallback onEdit;

  const _ProfileAvatar({required this.size, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size + 8,
      height: size + 8,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: size,
            height: size,
            decoration: const BoxDecoration(
              color: Color(0xFFE2ECD9),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.person,
              color: AppColors.primary,
              size: size * 0.67,
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: Material(
              color: AppColors.primary,
              shape: const CircleBorder(),
              child: InkWell(
                onTap: onEdit,
                customBorder: const CircleBorder(),
                child: const SizedBox(
                  width: 22,
                  height: 22,
                  child: Icon(
                    Icons.edit,
                    color: Colors.white,
                    size: 12,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AccountPageHeader extends StatelessWidget {
  final String title;

  const _AccountPageHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          tooltip: 'Kembali',
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.arrow_back_ios_new, size: 19),
        ),
        Text(
          title,
          style: const TextStyle(
            color: AppColors.text,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

class _ProfileFieldLabel extends StatelessWidget {
  final String label;

  const _ProfileFieldLabel(this.label);

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: AppColors.text,
        fontSize: 12,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

InputDecoration _profileFieldDecoration({
  required IconData icon,
  String? hint,
  bool filled = false,
}) {
  return InputDecoration(
    hintText: hint,
    prefixIcon: Icon(icon, size: 18, color: AppColors.mutedText),
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
    isDense: true,
    filled: filled,
    fillColor: const Color(0xFFF0EFE8),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(13),
      borderSide: const BorderSide(color: Color(0xFFDFDED7)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(13),
      borderSide: const BorderSide(color: AppColors.primary, width: 1.2),
    ),
  );
}

class _SettingsSectionLabel extends StatelessWidget {
  final String title;

  const _SettingsSectionLabel(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 3, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          color: AppColors.primary,
          fontSize: 12,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final List<Widget> children;

  const _SettingsCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFCFBF7),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEDEBE4)),
      ),
      child: Column(children: children),
    );
  }
}

class _SettingsToggle extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SettingsToggle({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: subtitle == null ? 48 : 68,
      child: Row(
        children: [
          const SizedBox(width: 13),
          Icon(icon, color: AppColors.primary, size: 19),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.text,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.mutedText,
                      fontSize: 9,
                      height: 1.2,
                    ),
                  ),
                ],
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeTrackColor: AppColors.primary,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          const SizedBox(width: 9),
        ],
      ),
    );
  }
}

class _SettingsAction extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? trailing;
  final VoidCallback onTap;

  const _SettingsAction({
    required this.icon,
    required this.title,
    this.trailing,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 48,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            child: Row(
              children: [
                Icon(icon, color: AppColors.primary, size: 19),
                const SizedBox(width: 11),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.text,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (trailing != null)
                  Text(
                    trailing!,
                    style: const TextStyle(
                      color: AppColors.mutedText,
                      fontSize: 10,
                    ),
                  ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.chevron_right,
                  color: AppColors.mutedText,
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
