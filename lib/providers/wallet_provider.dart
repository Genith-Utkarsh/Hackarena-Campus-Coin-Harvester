import 'package:flutter_riverpod/flutter_riverpod.dart';

class WalletState {
  final double walletBalance;
  final double pendingSavings;
  final double savingsGoal;
  final double monthlyHarvest;
  final double walletGrowthPercent;
  final double harvestGrowthPercent;
  final List<double> weeklyGrowth;

  const WalletState({
    this.walletBalance = 286.50,
    this.pendingSavings = 12,
    this.savingsGoal = 50,
    this.monthlyHarvest = 512,
    this.walletGrowthPercent = 12,
    this.harvestGrowthPercent = 24,
    this.weeklyGrowth = const [75, 150, 225, 260],
  });
}

final walletProvider = Provider<WalletState>((_) => const WalletState());
