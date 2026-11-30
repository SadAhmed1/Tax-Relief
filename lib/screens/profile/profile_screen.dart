import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../routes.dart';
import '../../widgets/app_bottom_nav_bar.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/ui_kit.dart';
import '../ai_chat/ai_chat_widgets.dart';
import 'components/profile_tile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _navIndex = 4;

  static const _items = [
    (Icons.person_outline, 'Edit Profile', AppRoutes.editProfile),
    (Icons.lock_outline, 'Change Password', AppRoutes.changePassword),
    (Icons.shield_outlined, 'Data & Privacy', AppRoutes.dataPrivacy),
    (Icons.download_outlined, 'Download My Data', AppRoutes.downloadData),
    (Icons.help_outline, 'Help & FAQs', AppRoutes.helpFaq),
    (Icons.description_outlined, 'Terms & Conditions', AppRoutes.terms),
    (Icons.privacy_tip_outlined, 'Privacy Policy', AppRoutes.privacy),
    (Icons.logout_rounded, 'Log Out', ''),
  ];

  Future<void> _logout() async {
    final ok = await showConfirmDialog(
      context,
      title: 'Log out?',
      message: 'You can sign back in any time with your email and password.',
      confirmLabel: 'Log Out',
      icon: Icons.logout_rounded,
      accent: AppColors.primary,
    );
    if (!ok || !mounted) return;
    Navigator.of(context)
        .pushNamedAndRemoveUntil(AppRoutes.login, (_) => false);
  }

  void _open(int index) {
    final item = _items[index];
    if (index == _items.length - 1) {
      _logout();
      return;
    }
    Navigator.of(context).pushNamed(item.$3);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyGradientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: [
                    CircularBackButton(
                      backgroundColor: Colors.white.withValues(alpha: 0.75),
                      iconColor: const Color(0xFF111827),
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      'Account',
                      style: pjs(
                        size: 22,
                        weight: FontWeight.w700,
                        color: const Color(0xFF111827),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 88,
                      height: 88,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.backgroundMint,
                        border: Border.all(color: Colors.white, width: 4),
                      ),
                      child: const Icon(Icons.person_rounded,
                          size: 44, color: AppColors.primary),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Kazuto',
                      style: pjs(
                        size: 18,
                        weight: FontWeight.w700,
                        color: const Color(0xFF111827),
                      ),
                    ),
                    Text(
                      'kazuto@email.com',
                      style: pjs(
                        size: 13,
                        weight: FontWeight.w400,
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                    const SizedBox(height: 14),
                    GestureDetector(
                      onTap: () => Navigator.of(context)
                          .pushNamed(AppRoutes.subscription),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E1F24),
                          borderRadius: BorderRadius.circular(9999),
                        ),
                        child: Text(
                          'Free Plan · Upgrade',
                          style: pjs(
                            size: 12,
                            weight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
                  itemCount: _items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final item = _items[index];
                    final isDestructive = item.$1 == Icons.logout_rounded;
                    return ProfileTile(
                      icon: item.$1,
                      title: item.$2,
                      destructive: isDestructive,
                      onTap: () => _open(index),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _navIndex,
        onTap: (index) {
          if (index == 0) {
            Navigator.of(context).pushReplacementNamed(AppRoutes.home);
            return;
          }
          if (index == 1) {
            Navigator.of(context).pushNamed(AppRoutes.taxServices);
            return;
          }
          if (index == 2) {
            Navigator.of(context).pushNamed(AppRoutes.aiChat);
            return;
          }
          if (index == 3) {
            Navigator.of(context).pushNamed(AppRoutes.documents);
            return;
          }
          setState(() => _navIndex = index);
        },
      ),
    );
  }
}
