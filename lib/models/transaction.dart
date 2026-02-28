class Transaction {
  final String id;
  final String title;
  final double amount;
  final String timeAgo;
  final String status; // Saved, Pending
  final double roundUp;

  const Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.timeAgo,
    this.status = 'Saved',
    this.roundUp = 0,
  });
}
