import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).user;
    if (user == null) return const SizedBox.shrink();

    final memberDate = '${_monthName(user.memberSince.month)} ${user.memberSince.year}';

    return Scaffold(
      body: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          children: [
            // ─── Header ────────────────────────────────
            Row(
              children: [
                Icon(Icons.arrow_back_rounded, color: context.textPrimary, size: 22),
                const SizedBox(width: 12),
                Text('Back', style: TextStyle(fontSize: 15, color: context.textPrimary)),
              ],
            ),
            const SizedBox(height: 16),
            Text('Profile', style: TextStyle(
              fontSize: 26, fontWeight: FontWeight.w700, color: context.textPrimary)),

            const SizedBox(height: 20),

            // ─── Profile Card ──────────────────────────
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: context.cardColor,
                borderRadius: AppTheme.cardRadius,
                border: Border.all(color: context.borderColor),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Avatar
                  Stack(
                    children: [
                      Container(
                        width: 64, height: 64,
                        decoration: BoxDecoration(
                          color: AppTheme.primary.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(32),
                          border: Border.all(color: AppTheme.primary, width: 2),
                        ),
                        child: Center(child: Text(
                          user.initial,
                          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: AppTheme.primary),
                        )),
                      ),
                      Positioned(
                        right: 0, top: 0,
                        child: Container(
                          width: 14, height: 14,
                          decoration: BoxDecoration(
                            color: AppTheme.primary,
                            shape: BoxShape.circle,
                            border: Border.all(color: context.cardColor, width: 2),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 0, bottom: 0,
                        child: Container(
                          width: 22, height: 22,
                          decoration: BoxDecoration(
                            color: AppTheme.primary,
                            shape: BoxShape.circle,
                            border: Border.all(color: context.cardColor, width: 2),
                          ),
                          child: const Icon(Icons.edit_rounded, color: Colors.white, size: 12),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 18),
                  // Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(user.name, style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w700, color: context.textPrimary)),
                        const SizedBox(height: 4),
                        Text('Member since $memberDate', style: TextStyle(
                          fontSize: 13, color: context.textSecondary)),
                        const SizedBox(height: 10),
                        _InfoRow(icon: Icons.email_outlined, text: user.email),
                        const SizedBox(height: 4),
                        _InfoRow(icon: Icons.phone_outlined, text: user.phone),
                        const SizedBox(height: 4),
                        _InfoRow(icon: Icons.location_on_outlined, text: user.location),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ─── Stats Row ─────────────────────────────
            Row(
              children: [
                Expanded(child: _ProfileStat(value: '₹${user.totalSaved.toStringAsFixed(0)}', label: 'Total\nSaved', color: AppTheme.primary)),
                const SizedBox(width: 10),
                Expanded(child: _ProfileStat(value: '₹${user.totalInvested.toStringAsFixed(0)}', label: 'Invested', color: AppTheme.primary)),
                const SizedBox(width: 10),
                Expanded(child: _ProfileStat(value: '${user.groupCount}', label: 'Groups', color: AppTheme.primary)),
              ],
            ),

            const SizedBox(height: 28),

            // ─── Account Section ───────────────────────
            Text('ACCOUNT', style: TextStyle(
              fontSize: 12, fontWeight: FontWeight.w600, color: context.textSecondary, letterSpacing: 1)),
            const SizedBox(height: 12),
            _MenuTile(icon: Icons.person_outline_rounded, label: 'Personal Information'),
            _MenuTile(icon: Icons.payment_rounded, label: 'Payment Methods'),
            _MenuTile(icon: Icons.shield_outlined, label: 'Privacy & Security'),
            _MenuTile(icon: Icons.notifications_outlined, label: 'Notifications'),

            const SizedBox(height: 24),

            // ─── Preferences Section ───────────────────
            Text('PREFERENCES', style: TextStyle(
              fontSize: 12, fontWeight: FontWeight.w600, color: context.textSecondary, letterSpacing: 1)),
            const SizedBox(height: 12),
            _MenuTile(icon: Icons.settings_outlined, label: 'App Settings'),
            _MenuTile(icon: Icons.help_outline_rounded, label: 'Help & Support'),

            const SizedBox(height: 24),

            // ─── Logout Button ─────────────────────────
            SizedBox(
              width: double.infinity, height: 50,
              child: OutlinedButton.icon(
                onPressed: () => ref.read(authProvider.notifier).logout(),
                icon: const Icon(Icons.logout_rounded, color: AppTheme.error),
                label: const Text('Logout', style: TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w600, color: AppTheme.error)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppTheme.error, width: 1.5),
                  shape: RoundedRectangleBorder(borderRadius: AppTheme.btnRadius),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ─── Version ───────────────────────────────
            Center(child: Text('CampusCoin Harvester v1.0.0',
              style: TextStyle(fontSize: 12, color: context.textHint))),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  String _monthName(int m) {
    const months = ['', 'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'];
    return months[m];
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: context.textSecondary),
        const SizedBox(width: 6),
        Expanded(child: Text(text, style: TextStyle(fontSize: 12, color: context.textSecondary))),
      ],
    );
  }
}

class _ProfileStat extends StatelessWidget {
  final String value;
  final String label;
  final Color color;
  const _ProfileStat({required this.value, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: AppTheme.cardRadius,
        border: Border.all(color: context.borderColor),
      ),
      child: Column(
        children: [
          Text(value, style: TextStyle(
            fontSize: 18, fontWeight: FontWeight.w700, color: color)),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(
            fontSize: 11, color: context.textSecondary, height: 1.2),
            textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  final IconData icon;
  final String label;
  const _MenuTile({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: AppTheme.cardRadius,
        border: Border.all(color: context.borderColor),
      ),
      child: ListTile(
        leading: Icon(icon, color: context.textSecondary, size: 22),
        title: Text(label, style: TextStyle(
          fontSize: 15, fontWeight: FontWeight.w500, color: context.textPrimary)),
        trailing: Icon(Icons.chevron_right_rounded, color: context.textHint, size: 22),
        shape: RoundedRectangleBorder(borderRadius: AppTheme.cardRadius),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        onTap: () {},
      ),
    );
  }
}
