class GroupFund {
  final String id;
  final String name;
  final int memberCount;
  final double totalSavings;
  final double yourShare;
  final double returnPercent;
  final bool isJoined;
  final String? category;

  const GroupFund({
    required this.id,
    required this.name,
    required this.memberCount,
    required this.totalSavings,
    this.yourShare = 0,
    this.returnPercent = 0,
    this.isJoined = false,
    this.category,
  });
}
