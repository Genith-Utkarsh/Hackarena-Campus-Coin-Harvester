import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/investment.dart';
import '../providers/investment_provider.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';

class InvestScreen extends ConsumerWidget {
  const InvestScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final investments = ref.watch(investmentProvider);
    final user = ref.watch(authProvider).user;

    final regular = investments.where((i) => !i.isCampusReward).toList();
    final campus = investments.where((i) => i.isCampusReward).toList();

    return Scaffold(
      body: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          children: [
            // ─── Header ────────────────────────────────
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Investments', style: TextStyle(
                        fontSize: 26, fontWeight: FontWeight.w700, color: context.textPrimary)),
                      const SizedBox(height: 4),
                      Text('Explore investment options', style: TextStyle(
                        fontSize: 14, color: context.textSecondary)),
                    ],
                  ),
                ),
                Container(
                  width: 42, height: 42,
                  decoration: BoxDecoration(
                    color: context.cardColor,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: context.borderColor),
                  ),
                  child: Icon(Icons.filter_list_rounded, color: AppTheme.primary, size: 20),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ─── Stats Row ─────────────────────────────
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: context.cardColor,
                borderRadius: AppTheme.cardRadius,
                border: Border.all(color: context.borderColor),
              ),
              child: Row(
                children: [
                  _MiniStat(label: 'Available to Invest', value: '₹${user?.totalSaved.toStringAsFixed(2) ?? "0"}'),
                  const SizedBox(width: 24),
                  _MiniStat(label: 'Total Invested', value: '₹${user?.totalInvested.toStringAsFixed(0) ?? "0"}', isGreen: true),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // ─── Section Title ─────────────────────────
            Text('Individual Investment', style: TextStyle(
              fontSize: 16, fontWeight: FontWeight.w600, color: context.textPrimary)),
            const SizedBox(height: 14),

            // ─── Investment Cards ──────────────────────
            ...regular.map((inv) => _InvestmentCard(investment: inv)),

            if (campus.isNotEmpty) ...[
              const SizedBox(height: 20),
              Text('Campus Rewards', style: TextStyle(
                fontSize: 16, fontWeight: FontWeight.w600, color: context.textPrimary)),
              const SizedBox(height: 14),
              ...campus.map((inv) => _InvestmentCard(investment: inv, isCampus: true)),
            ],

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final String value;
  final bool isGreen;

  const _MiniStat({required this.label, required this.value, this.isGreen = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 12, color: context.textSecondary)),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(
          fontSize: 20, fontWeight: FontWeight.w700,
          color: isGreen ? AppTheme.primary : context.textPrimary,
        )),
      ],
    );
  }
}

class _InvestmentCard extends StatelessWidget {
  final Investment investment;
  final bool isCampus;

  const _InvestmentCard({required this.investment, this.isCampus = false});

  @override
  Widget build(BuildContext context) {
    final risk = investment.riskLevel;
    final riskColor = risk == 'High'
        ? AppTheme.error
        : risk == 'Medium'
            ? AppTheme.warning
            : AppTheme.primary;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: AppTheme.cardRadius,
        border: Border.all(color: context.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Name + Return
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(investment.name, style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600, color: context.textPrimary)),
                    const SizedBox(height: 2),
                    Text(investment.description, style: TextStyle(
                      fontSize: 12, color: context.textSecondary)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        investment.returnPercent > 10
                            ? Icons.trending_up_rounded
                            : Icons.trending_flat_rounded,
                        color: AppTheme.primary, size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text('${investment.returnPercent.toInt()}%', style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.primary)),
                    ],
                  ),
                  Text(investment.returnPeriod, style: TextStyle(
                    fontSize: 11, color: context.textSecondary)),
                ],
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Risk + Min Amount badges
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: riskColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text('$risk Risk', style: TextStyle(
                  fontSize: 11, fontWeight: FontWeight.w600, color: riskColor)),
              ),
              const SizedBox(width: 8),
              Text('Min ₹${investment.minAmount.toInt()}', style: TextStyle(
                fontSize: 12, color: context.textSecondary)),
            ],
          ),

          const SizedBox(height: 14),

          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: investment.progress,
              minHeight: 5,
              backgroundColor: context.isDark ? AppTheme.surfaceDark : const Color(0xFFE0E4E8),
              valueColor: const AlwaysStoppedAnimation(AppTheme.primary),
            ),
          ),

          const SizedBox(height: 14),

          // Action button
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton(
              onPressed: () => _showInvestDialog(context, investment),
              style: ElevatedButton.styleFrom(
                backgroundColor: isCampus ? AppTheme.primary : AppTheme.primary,
                shape: RoundedRectangleBorder(borderRadius: AppTheme.btnRadius),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(isCampus ? 'Redeem Now' : 'Invest Now'),
                  const SizedBox(width: 6),
                  const Icon(Icons.arrow_forward_rounded, size: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showInvestDialog(BuildContext context, Investment inv) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: context.cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        contentPadding: const EdgeInsets.all(28),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle_rounded, color: AppTheme.primary, size: 56),
            const SizedBox(height: 16),
            Text('Investment Initiated!', style: TextStyle(
              fontSize: 18, fontWeight: FontWeight.w700, color: context.textPrimary)),
            const SizedBox(height: 8),
            Text('₹${inv.minAmount.toInt()} invested in ${inv.name}',
              style: TextStyle(fontSize: 13, color: context.textSecondary),
              textAlign: TextAlign.center),
            const SizedBox(height: 24),
            SizedBox(width: double.infinity, child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Done'),
            )),
          ],
        ),
      ),
    );
  }
}
