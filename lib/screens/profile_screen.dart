import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: const Text('Profile', style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        children: [
          // Profile header
          Container(
            color: AppColors.surface,
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
            child: Column(
              children: [
                Stack(
                  children: [
                    Container(
                      width: 88,
                      height: 88,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.gradientStart, AppColors.gradientEnd],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.25),
                            blurRadius: 16,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          'JM',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.divider),
                        ),
                        child: const Icon(Icons.camera_alt_outlined, size: 14, color: AppColors.textMedium),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Text(
                  'John Mwangi',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textDark),
                ),
                const SizedBox(height: 4),
                const Text(
                  '+254 700 000 000',
                  style: TextStyle(fontSize: 14, color: AppColors.textMedium),
                ),
                const SizedBox(height: 4),
                const Text(
                  'john.mwangi@email.com',
                  style: TextStyle(fontSize: 13, color: AppColors.textLight),
                ),
                const SizedBox(height: 16),
                // Stats
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _StatChip(label: 'Orders', value: '12'),
                    const SizedBox(width: 12),
                    _StatChip(label: 'Wishlist', value: '5'),
                    const SizedBox(width: 12),
                    _StatChip(label: 'Reviews', value: '3'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Account section
          _buildSection(context, 'Account', [
            _MenuItem(icon: Icons.person_outline, label: 'Personal Information', onTap: () {}),
            _MenuItem(icon: Icons.location_on_outlined, label: 'Saved Addresses', onTap: () {}),
            _MenuItem(icon: Icons.credit_card_outlined, label: 'Payment Methods', onTap: () {}),
            _MenuItem(icon: Icons.receipt_long_outlined, label: 'My Orders', onTap: () {}),
          ]),
          const SizedBox(height: 12),
          // Preferences
          _buildSection(context, 'Preferences', [
            _MenuItem(icon: Icons.notifications_outlined, label: 'Notifications', onTap: () {}, trailing: Switch(
              value: true,
              onChanged: (_) {},
              activeColor: AppColors.primary,
            )),
            _MenuItem(icon: Icons.language_outlined, label: 'Language', onTap: () {}, trailingText: 'English'),
            _MenuItem(icon: Icons.attach_money, label: 'Currency', onTap: () {}, trailingText: 'KES'),
          ]),
          const SizedBox(height: 12),
          // Support
          _buildSection(context, 'Support', [
            _MenuItem(icon: Icons.help_outline_rounded, label: 'Help & FAQ', onTap: () {}),
            _MenuItem(icon: Icons.chat_bubble_outline_rounded, label: 'Contact Us', onTap: () {}),
            _MenuItem(icon: Icons.star_border_rounded, label: 'Rate the App', onTap: () {}),
            _MenuItem(icon: Icons.info_outline_rounded, label: 'About AutoSpark', onTap: () {}),
          ]),
          const SizedBox(height: 12),
          // Placeholder for auth
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.06),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.primary.withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.lock_outline, color: AppColors.primary),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Authentication Coming Soon',
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.primary)),
                        Text('Login & signup will be available shortly.',
                            style: TextStyle(fontSize: 11, color: AppColors.textMedium)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, List<Widget> items) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 0),
      decoration: const BoxDecoration(
        color: AppColors.surface,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.textLight,
                letterSpacing: 1,
              ),
            ),
          ),
          ...items,
          const Divider(height: 0, color: AppColors.divider),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  const _StatChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        children: [
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textDark)),
          Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textMedium)),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Widget? trailing;
  final String? trailingText;

  const _MenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.trailing,
    this.trailingText,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 20, color: AppColors.textMedium),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(label,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textDark)),
            ),
            if (trailing != null) trailing!
            else if (trailingText != null) ...[
              Text(trailingText!,
                  style: const TextStyle(fontSize: 12, color: AppColors.textMedium)),
              const SizedBox(width: 4),
            ],
            if (trailing == null)
              const Icon(Icons.chevron_right, size: 18, color: AppColors.textLight),
          ],
        ),
      ),
    );
  }
}
