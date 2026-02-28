class Investment {
  final String id;
  final String name;
  final String description;
  final double returnPercent;
  final String returnPeriod;
  final String riskLevel; // Low, Medium, High
  final double minAmount;
  final double investedAmount;
  final double progress;
  final bool isCampusReward;

  const Investment({
    required this.id,
    required this.name,
    this.description = '',
    required this.returnPercent,
    this.returnPeriod = '1Y Return',
    required this.riskLevel,
    required this.minAmount,
    this.investedAmount = 0,
    this.progress = 0,
    this.isCampusReward = false,
  });
}
