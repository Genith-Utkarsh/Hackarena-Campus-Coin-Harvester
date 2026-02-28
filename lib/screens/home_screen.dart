import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/auth_provider.dart';
import '../providers/wallet_provider.dart';
import '../providers/transaction_provider.dart';
import '../theme/app_theme.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);
    final wallet = ref.watch(walletProvider);
    final txns = ref.watch(transactionProvider);
    final user = auth.user;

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
                      Text('Welcome back,', style: TextStyle(fontSize: 14, color: context.textSecondary)),
                      const SizedBox(height: 2),
                      Text(user?.name ?? 'Student',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: context.textPrimary)),
                    ],
                  ),
                ),
                Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(
                    color: AppTheme.primary,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Center(child: Text(
                    user?.initial ?? 'S',
                    style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
                  )),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // ─── Wallet Balance Card ───────────────────
            _StatCard(
              icon: Icons.account_balance_wallet_outlined,
              label: 'Wallet Balance',
              value: '₹${wallet.walletBalance.toStringAsFixed(2)}',
              badge: '+${wallet.walletGrowthPercent.toInt()}%',
            ),
            const SizedBox(height: 12),

            // ─── Pending Savings Card ──────────────────
            _StatCard(
              icon: Icons.sync_rounded,
              label: 'Pending Savings',
              value: '₹${wallet.pendingSavings.toInt()}',
              badge: '₹${wallet.savingsGoal.toInt()} goal',
              badgeIsGreen: false,
            ),
            const SizedBox(height: 12),

            // ─── Monthly Harvest Card ──────────────────
            _StatCard(
              icon: Icons.trending_up_rounded,
              label: 'Monthly Harvest',
              value: '₹${wallet.monthlyHarvest.toInt()}',
              badge: '+${wallet.harvestGrowthPercent.toInt()}%',
            ),
            const SizedBox(height: 24),

            // ─── Wallet Growth Chart ───────────────────
            _WalletGrowthCard(data: wallet.weeklyGrowth, growthPercent: wallet.harvestGrowthPercent),

            const SizedBox(height: 28),

            // ─── Trending Investments ──────────────────
            Text('Trending Investments',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: context.textPrimary, fontStyle: FontStyle.italic)),
            const SizedBox(height: 14),
            _TrendRow(name: 'Gold ETF', value: '+1.8%', isUp: true),
            _TrendRow(name: 'Nifty 50', value: '+2.3%', isUp: true),
            _TrendRow(name: 'Liquid Fund', value: 'Stable', isUp: false, isStable: true),

            const SizedBox(height: 28),

            // ─── Recent Transactions ───────────────────
            Text('Recent Transactions',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: context.textPrimary)),
            const SizedBox(height: 14),
            ...txns.map((t) => _TransactionTile(txn: t)),

            const SizedBox(height: 24),

            // ─── Action Buttons ────────────────────────
            _ActionButton(
              icon: Icons.auto_awesome,
              label: 'Invest Now',
              onTap: () => context.go('/invest'),
            ),
            const SizedBox(height: 12),
            _ActionButton(
              icon: Icons.auto_awesome,
              label: 'Group Savings',
              onTap: () => context.go('/groups'),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// ─── Stat Card ─────────────────────────────────────────────
class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String badge;
  final bool badgeIsGreen;

  const _StatCard({
    required this.icon, required this.label,
    required this.value, required this.badge,
    this.badgeIsGreen = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
              Container(
                width: 36, height: 36,
                decoration: BoxDecoration(
                  color: context.isDark ? AppTheme.surfaceDark : const Color(0xFFEEF2F5),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: context.textSecondary, size: 18),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: badgeIsGreen
                      ? AppTheme.primary.withValues(alpha: 0.12)
                      : context.isDark ? AppTheme.surfaceDark : const Color(0xFFEEF2F5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(badge, style: TextStyle(
                  fontSize: 12, fontWeight: FontWeight.w600,
                  color: badgeIsGreen ? AppTheme.primary : context.textSecondary,
                )),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(label, style: TextStyle(fontSize: 13, color: context.textSecondary)),
          const SizedBox(height: 4),
          Text(value, style: TextStyle(
            fontSize: 28, fontWeight: FontWeight.w700, color: context.textPrimary, letterSpacing: -0.5,
          )),
        ],
      ),
    );
  }
}

// ─── Wallet Growth Chart ───────────────────────────────────
class _WalletGrowthCard extends StatelessWidget {
  final List<double> data;
  final double growthPercent;

  const _WalletGrowthCard({required this.data, required this.growthPercent});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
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
              Text('Wallet Growth', style: TextStyle(
                fontSize: 15, fontWeight: FontWeight.w600, color: context.textPrimary)),
              const Spacer(),
              Icon(Icons.trending_up_rounded, color: AppTheme.primary, size: 16),
              const SizedBox(width: 4),
              Text('${growthPercent.toInt()}%', style: const TextStyle(
                fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.primary)),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 140,
            child: CustomPaint(
              size: const Size(double.infinity, 140),
              painter: _GrowthChartPainter(
                data: data,
                isDark: context.isDark,
                lineColor: context.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GrowthChartPainter extends CustomPainter {
  final List<double> data;
  final bool isDark;
  final Color lineColor;

  _GrowthChartPainter({required this.data, required this.isDark, required this.lineColor});

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;
    final labels = ['W1', 'W2', 'W3', 'W4'];
    final maxVal = data.reduce(max) * 1.25;
    final yLabels = [0.0, maxVal * 0.25, maxVal * 0.5, maxVal * 0.75, maxVal];
    const padLeft = 40.0;
    const padBottom = 28.0;
    const padTop = 8.0;
    final chartH = size.height - padBottom - padTop;
    final chartW = size.width - padLeft;

    final gridPaint = Paint()
      ..color = isDark ? const Color(0xFF21262D) : const Color(0xFFE0E4E8)
      ..strokeWidth = 0.5;
    final labelStyle = TextStyle(fontSize: 10, color: isDark ? const Color(0xFF484F58) : const Color(0xFF8C959F));

    // Grid lines + Y labels
    for (int i = 0; i < yLabels.length; i++) {
      final y = padTop + chartH * (1 - yLabels[i] / maxVal);
      canvas.drawLine(Offset(padLeft, y), Offset(size.width, y), gridPaint);
      final tp = TextPainter(
        text: TextSpan(text: yLabels[i].toInt().toString(), style: labelStyle),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(padLeft - tp.width - 8, y - tp.height / 2));
    }

    // Data points + line
    final points = <Offset>[];
    for (int i = 0; i < data.length; i++) {
      final x = padLeft + (i / (labels.length - 1)) * chartW;
      final y = padTop + chartH * (1 - data[i] / maxVal);
      points.add(Offset(x, y));
    }

    // Gradient fill
    final fillPath = Path()..moveTo(points.first.dx, padTop + chartH);
    for (final p in points) { fillPath.lineTo(p.dx, p.dy); }
    fillPath.lineTo(points.last.dx, padTop + chartH);
    fillPath.close();
    canvas.drawPath(fillPath, Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter, end: Alignment.bottomCenter,
        colors: [AppTheme.primary.withValues(alpha: 0.2), AppTheme.primary.withValues(alpha: 0.0)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)));

    // Line
    final linePath = Path()..moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      final cp1 = Offset(points[i - 1].dx + (points[i].dx - points[i - 1].dx) * 0.4, points[i - 1].dy);
      final cp2 = Offset(points[i].dx - (points[i].dx - points[i - 1].dx) * 0.4, points[i].dy);
      linePath.cubicTo(cp1.dx, cp1.dy, cp2.dx, cp2.dy, points[i].dx, points[i].dy);
    }
    canvas.drawPath(linePath, Paint()
      ..color = AppTheme.primary
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round);

    // Dots
    for (final p in points) {
      canvas.drawCircle(p, 5, Paint()..color = AppTheme.primary);
      canvas.drawCircle(p, 2.5, Paint()..color = Colors.white);
    }

    // X labels
    for (int i = 0; i < labels.length; i++) {
      final x = padLeft + (i / (labels.length - 1)) * chartW;
      final tp = TextPainter(
        text: TextSpan(text: labels[i], style: labelStyle),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(x - tp.width / 2, size.height - tp.height));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// ─── Trending Row ──────────────────────────────────────────
class _TrendRow extends StatelessWidget {
  final String name;
  final String value;
  final bool isUp;
  final bool isStable;

  const _TrendRow({required this.name, required this.value, this.isUp = false, this.isStable = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: AppTheme.cardRadius,
        border: Border.all(color: context.borderColor),
      ),
      child: Row(
        children: [
          Text(name, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: context.textPrimary)),
          const Spacer(),
          if (!isStable) Icon(Icons.trending_up_rounded, color: AppTheme.primary, size: 16),
          if (isStable) Text('—  ', style: TextStyle(color: context.textSecondary)),
          const SizedBox(width: 4),
          Text(value, style: TextStyle(
            fontSize: 14, fontWeight: FontWeight.w600,
            color: isStable ? context.textSecondary : AppTheme.primary,
          )),
        ],
      ),
    );
  }
}

// ─── Transaction Tile ──────────────────────────────────────
class _TransactionTile extends StatelessWidget {
  final dynamic txn;
  const _TransactionTile({required this.txn});

  @override
  Widget build(BuildContext context) {
    final isSaved = txn.status == 'Saved';
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: AppTheme.cardRadius,
        border: Border.all(color: context.borderColor),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(txn.title, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: context.textPrimary)),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: isSaved ? AppTheme.primary.withValues(alpha: 0.12) : AppTheme.warning.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(txn.status, style: TextStyle(
                        fontSize: 10, fontWeight: FontWeight.w600,
                        color: isSaved ? AppTheme.primary : AppTheme.warning,
                      )),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text('₹${txn.amount.toInt()} • ${txn.timeAgo}',
                  style: TextStyle(fontSize: 12, color: context.textSecondary)),
              ],
            ),
          ),
          Text('+₹${txn.roundUp.toInt()}', style: const TextStyle(
            fontSize: 15, fontWeight: FontWeight.w700, color: AppTheme.primary)),
        ],
      ),
    );
  }
}

// ─── Action Button ─────────────────────────────────────────
class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppTheme.primary,
      borderRadius: AppTheme.btnRadius,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppTheme.btnRadius,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 18),
              const SizedBox(width: 10),
              Text(label, style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
              const SizedBox(width: 8),
              const Icon(Icons.north_east_rounded, color: Colors.white, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}
