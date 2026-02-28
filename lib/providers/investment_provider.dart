import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/investment.dart';

final investmentProvider = Provider<List<Investment>>((_) => const [
  Investment(
    id: 'inv1', name: 'Gold ETF',
    description: 'Invest in digital gold',
    returnPercent: 12, riskLevel: 'Low', minAmount: 100,
    investedAmount: 500, progress: 0.65,
  ),
  Investment(
    id: 'inv2', name: 'Nifty 50 Index Fund',
    description: 'Top 50 companies index',
    returnPercent: 15, riskLevel: 'Medium', minAmount: 500,
    investedAmount: 1200, progress: 0.45,
  ),
  Investment(
    id: 'inv3', name: 'Liquid Fund',
    description: 'Low-risk liquid assets',
    returnPercent: 6, riskLevel: 'Low', minAmount: 50,
    investedAmount: 800, progress: 0.8,
  ),
  Investment(
    id: 'inv4', name: 'Debt Fund',
    description: 'Stable debt securities',
    returnPercent: 7, riskLevel: 'Low', minAmount: 200,
    investedAmount: 400, progress: 0.35,
  ),
  Investment(
    id: 'inv5', name: 'Equity Fund',
    description: 'High-growth equity stocks',
    returnPercent: 18, riskLevel: 'High', minAmount: 1000,
    investedAmount: 600, progress: 0.2,
  ),
  Investment(
    id: 'inv6', name: 'Campus Rewards',
    description: 'Redeem for campus perks',
    returnPercent: 8, riskLevel: 'Low', minAmount: 10,
    investedAmount: 0, progress: 0, isCampusReward: true,
  ),
]);
