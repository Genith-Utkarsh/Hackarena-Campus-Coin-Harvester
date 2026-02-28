import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/group_fund.dart';
import '../providers/group_provider.dart';
import '../theme/app_theme.dart';

class GroupsScreen extends ConsumerWidget {
  const GroupsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final groups = ref.watch(groupProvider);
    final suggested = ref.watch(suggestedGroupProvider);

    final totalSaved = groups.fold(0.0, (s, g) => s + g.totalSavings);
    final yourShare = groups.fold(0.0, (s, g) => s + g.yourShare);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          children: [
            // ─── Header ────────────────────────────────
            Text('Group Savings', style: TextStyle(
              fontSize: 26, fontWeight: FontWeight.w700, color: context.textPrimary)),
            const SizedBox(height: 4),
            Text('Save and invest together with friends', style: TextStyle(
              fontSize: 14, color: context.textSecondary)),

            const SizedBox(height: 20),

            // ─── Stats Card ────────────────────────────
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: context.cardColor,
                borderRadius: AppTheme.cardRadius,
                border: Border.all(color: context.borderColor),
              ),
              child: Row(
                children: [
                  _GroupStat(label: 'Active\nGroups', value: '${groups.length}', isGreen: true),
                  const SizedBox(width: 20),
                  _GroupStat(label: 'Total Saved', value: '₹${totalSaved.toInt()}'),
                  const SizedBox(width: 20),
                  _GroupStat(label: 'Your Share', value: '₹${yourShare.toInt()}'),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // ─── Your Groups ───────────────────────────
            Text('Your Groups', style: TextStyle(
              fontSize: 16, fontWeight: FontWeight.w600, color: context.textPrimary)),
            const SizedBox(height: 14),
            ...groups.map((g) => _JoinedGroupCard(group: g)),

            const SizedBox(height: 16),

            // ─── Create / Join Buttons ─────────────────
            _GreenActionButton(
              icon: Icons.add_rounded,
              label: 'Create New Group',
              filled: true,
              onTap: () => _showCreateDialog(context),
            ),
            const SizedBox(height: 12),
            _GreenActionButton(
              icon: Icons.group_add_outlined,
              label: 'Join Existing Group',
              filled: false,
              onTap: () {},
            ),

            const SizedBox(height: 28),

            // ─── Suggested Groups ──────────────────────
            Text('Suggested Groups', style: TextStyle(
              fontSize: 16, fontWeight: FontWeight.w600, color: context.textPrimary)),
            const SizedBox(height: 14),
            ...suggested.map((g) => _SuggestedGroupCard(group: g)),

            const SizedBox(height: 24),

            // ─── How it works ──────────────────────────
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: context.cardColor,
                borderRadius: AppTheme.cardRadius,
                border: Border.all(color: context.borderColor),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('How it works:', style: TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w600, color: context.textPrimary)),
                  const SizedBox(height: 8),
                  Text(
                    'Group funds are invested collectively. Each member can track contributions transparently and withdraw their share anytime.',
                    style: TextStyle(fontSize: 13, color: context.textSecondary, height: 1.5),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  void _showCreateDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: context.cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        contentPadding: const EdgeInsets.all(28),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.groups_rounded, color: AppTheme.primary, size: 48),
            const SizedBox(height: 16),
            Text('Create Group', style: TextStyle(
              fontSize: 18, fontWeight: FontWeight.w700, color: context.textPrimary)),
            const SizedBox(height: 8),
            Text('Group creation coming soon! Share the app to invite friends.',
              style: TextStyle(fontSize: 13, color: context.textSecondary),
              textAlign: TextAlign.center),
            const SizedBox(height: 24),
            SizedBox(width: double.infinity, child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Got It'),
            )),
          ],
        ),
      ),
    );
  }
}

class _GroupStat extends StatelessWidget {
  final String label;
  final String value;
  final bool isGreen;

  const _GroupStat({required this.label, required this.value, this.isGreen = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 12, color: context.textSecondary, height: 1.3)),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(
          fontSize: 22, fontWeight: FontWeight.w700,
          color: isGreen ? AppTheme.primary : context.textPrimary,
        )),
      ],
    );
  }
}

class _JoinedGroupCard extends StatelessWidget {
  final GroupFund group;
  const _JoinedGroupCard({required this.group});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: AppTheme.cardRadius,
        border: Border.all(color: context.borderColor),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 42, height: 42,
                decoration: BoxDecoration(
                  color: AppTheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.groups_rounded, color: AppTheme.primary, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(group.name, style: TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w600, color: context.textPrimary)),
                    Text('${group.memberCount} members', style: TextStyle(
                      fontSize: 12, color: context.textSecondary)),
                  ],
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.trending_up_rounded, color: AppTheme.primary, size: 14),
                  const SizedBox(width: 4),
                  Text('+${group.returnPercent.toInt()}%', style: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.primary)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _GGroupStat(label: 'Total Savings', value: '₹${group.totalSavings.toInt()}', isGreen: true),
              const SizedBox(width: 32),
              _GGroupStat(label: 'Your Share', value: '₹${group.yourShare.toInt()}'),
            ],
          ),
        ],
      ),
    );
  }
}

class _GGroupStat extends StatelessWidget {
  final String label;
  final String value;
  final bool isGreen;

  const _GGroupStat({required this.label, required this.value, this.isGreen = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 11, color: context.textSecondary)),
        const SizedBox(height: 2),
        Text(value, style: TextStyle(
          fontSize: 17, fontWeight: FontWeight.w700,
          color: isGreen ? AppTheme.primary : context.textPrimary,
        )),
      ],
    );
  }
}

class _SuggestedGroupCard extends StatelessWidget {
  final GroupFund group;
  const _SuggestedGroupCard({required this.group});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: AppTheme.cardRadius,
        border: Border.all(color: context.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(group.name, style: TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w600, color: context.textPrimary)),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('₹${group.totalSavings.toInt()}', style: TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w600, color: context.textPrimary)),
                  Text('Total saved', style: TextStyle(fontSize: 11, color: context.textSecondary)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              if (group.category != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(group.category!, style: const TextStyle(
                    fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.primary)),
                ),
              Text('${group.memberCount} members', style: TextStyle(
                fontSize: 12, color: context.textSecondary)),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity, height: 42,
            child: OutlinedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text('Request sent to join ${group.name}!'),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: AppTheme.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ));
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.primary,
                side: const BorderSide(color: AppTheme.primary),
                shape: RoundedRectangleBorder(borderRadius: AppTheme.btnRadius),
              ),
              child: const Text('Request to Join', style: TextStyle(fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }
}

class _GreenActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool filled;
  final VoidCallback onTap;

  const _GreenActionButton({required this.icon, required this.label, required this.filled, required this.onTap});

  @override
  Widget build(BuildContext context) {
    if (filled) {
      return SizedBox(
        width: double.infinity, height: 50,
        child: ElevatedButton.icon(
          onPressed: onTap,
          icon: Icon(icon),
          label: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward_rounded, size: 16),
            ],
          ),
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(borderRadius: AppTheme.btnRadius),
          ),
        ),
      );
    }
    return SizedBox(
      width: double.infinity, height: 50,
      child: OutlinedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, color: context.textPrimary),
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: TextStyle(color: context.textPrimary)),
            const SizedBox(width: 8),
            Icon(Icons.arrow_forward_rounded, size: 16, color: context.textPrimary),
          ],
        ),
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: context.borderColor),
          shape: RoundedRectangleBorder(borderRadius: AppTheme.btnRadius),
        ),
      ),
    );
  }
}
