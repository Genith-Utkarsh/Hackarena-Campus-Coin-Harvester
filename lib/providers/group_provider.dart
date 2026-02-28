import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/group_fund.dart';

final groupProvider = Provider<List<GroupFund>>((_) => const [
  // Joined
  GroupFund(id: 'g1', name: 'Hackathon Team Fund', memberCount: 4, totalSavings: 820, yourShare: 210, returnPercent: 12, isJoined: true),
  GroupFund(id: 'g2', name: 'Goa Trip Fund', memberCount: 8, totalSavings: 1240, yourShare: 320, returnPercent: 18, isJoined: true),
]);

final suggestedGroupProvider = Provider<List<GroupFund>>((_) => const [
  GroupFund(id: 'sg1', name: 'Campus Library Fund', memberCount: 12, totalSavings: 2450, category: 'Education'),
  GroupFund(id: 'sg2', name: 'Tech Fest 2026', memberCount: 8, totalSavings: 1680, category: 'Events'),
  GroupFund(id: 'sg3', name: 'Sports Equipment', memberCount: 15, totalSavings: 3200, category: 'Sports'),
]);
