import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/transaction.dart';

final transactionProvider = Provider<List<Transaction>>((_) => const [
  Transaction(id: 't1', title: 'Chaiwala', amount: 247, timeAgo: '2h ago', status: 'Saved', roundUp: 3),
  Transaction(id: 't2', title: 'PMC Bus', amount: 23, timeAgo: '5h ago', status: 'Saved', roundUp: 7),
  Transaction(id: 't3', title: 'VIT Canteen', amount: 68, timeAgo: '1d ago', status: 'Saved', roundUp: 2),
  Transaction(id: 't4', title: 'Xerox Center', amount: 34, timeAgo: '2d ago', status: 'Pending', roundUp: 6),
]);
