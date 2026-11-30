import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../routes.dart';
import '../../widgets/ui_kit.dart';

class DeleteAccountScreen extends StatelessWidget {
  const DeleteAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Delete Account',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const IconTile(
                  icon: Icons.warning_amber_rounded,
                  size: 72,
                  radius: 22,
                  background: Color(0xFFFEF2F2),
                  iconColor: Color(0xFFDC2626),
                ),
                const SizedBox(height: 16),
                Text(
                  'This can’t be undone',
                  textAlign: TextAlign.center,
                  style: uiText(
                    size: 20,
                    weight: FontWeight.w800,
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Deleting your account removes your documents, chat history and subscription permanently.',
                  textAlign: TextAlign.center,
                  style: uiText(
                    size: 13,
                    weight: FontWeight.w400,
                    color: const Color(0xFF6B7280),
                    height: 20 / 13,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () async {
                final ok = await showConfirmDialog(
                  context,
                  title: 'Delete account?',
                  message:
                      'Your account and all data will be permanently deleted. This can’t be undone.',
                  confirmLabel: 'Delete',
                  icon: Icons.delete_forever_rounded,
                );
                if (ok && context.mounted) {
                  Navigator.of(context)
                      .pushNamedAndRemoveUntil(
                        AppRoutes.accountDeleted,
                        (_) => false,
                      );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFEF4444),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9999),
                ),
              ),
              child: Text(
                'Delete My Account',
                style: uiText(
                  size: 15,
                  weight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Text(
                'Keep my account',
                style: uiText(
                  size: 13.5,
                  weight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Account Deleted
// ---------------------------------------------------------------------------
class AccountDeletedScreen extends StatelessWidget {
  const AccountDeletedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionScaffold(
      title: 'Account Deleted',
      scrollable: false,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 110,
              height: 110,
              decoration: const BoxDecoration(
                color: Color(0xFFF1F5F9),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_rounded,
                  size: 54, color: Color(0xFF64748B)),
            ),
            const SizedBox(height: 24),
            Text(
              'Your account has been deleted',
              textAlign: TextAlign.center,
              style: uiText(
                size: 21,
                weight: FontWeight.w800,
                color: const Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Thanks for using TaxRelief gpt. You can create a new account any time.',
              textAlign: TextAlign.center,
              style: uiText(
                size: 13,
                weight: FontWeight.w400,
                color: const Color(0xFF6B7280),
                height: 20 / 13,
              ),
            ),
            const SizedBox(height: 26),
            SizedBox(
              width: double.infinity,
              child: PrimaryButton(
                text: 'Back to Start',
                onPressed: () => Navigator.of(context)
                    .pushNamedAndRemoveUntil(AppRoutes.login, (_) => false),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
