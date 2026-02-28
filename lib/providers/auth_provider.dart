import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class AuthState {
  final bool isLoggedIn;
  final bool isLoading;
  final UserModel? user;
  final String? error;

  const AuthState({this.isLoggedIn = false, this.isLoading = false, this.user, this.error});

  AuthState copyWith({bool? isLoggedIn, bool? isLoading, UserModel? user, String? error}) {
    return AuthState(
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      isLoading: isLoading ?? this.isLoading,
      user: user ?? this.user,
      error: error,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState()) {
    _checkSession();
  }

  static final _users = {
    'STU001': UserModel(
      studentId: 'STU001', name: 'Kiran Kumar',
      email: 'kiran.kumar@vit.ac.in', phone: '+91 98765 43210',
      location: 'Vellore, Tamil Nadu', memberSince: DateTime(2025, 1, 15),
      totalSaved: 1248, totalInvested: 3500, groupCount: 2,
    ),
    'STU002': UserModel(
      studentId: 'STU002', name: 'Priya Patel',
      email: 'priya.patel@vit.ac.in', phone: '+91 91234 56789',
      location: 'Vellore, Tamil Nadu', memberSince: DateTime(2025, 3, 1),
      totalSaved: 890, totalInvested: 2100, groupCount: 1,
    ),
    'STU003': UserModel(
      studentId: 'STU003', name: 'Rahul Gupta',
      email: 'rahul.gupta@vit.ac.in', phone: '+91 87654 32100',
      location: 'Vellore, Tamil Nadu', memberSince: DateTime(2025, 2, 10),
      totalSaved: 2340, totalInvested: 5200, groupCount: 3,
    ),
    'DEMO': UserModel(
      studentId: 'DEMO', name: 'Demo Student',
      email: 'demo@campuscoin.in', phone: '+91 00000 00000',
      location: 'Mumbai, Maharashtra', memberSince: DateTime(2025, 6, 1),
      totalSaved: 286.50, totalInvested: 3500, groupCount: 2,
    ),
  };

  Future<void> _checkSession() async {
    final prefs = await SharedPreferences.getInstance();
    final id = prefs.getString('student_id');
    if (id != null && _users.containsKey(id)) {
      state = AuthState(isLoggedIn: true, user: _users[id]);
    }
  }

  Future<bool> login(String studentId) async {
    state = state.copyWith(isLoading: true, error: null);
    await Future.delayed(const Duration(milliseconds: 800));

    final id = studentId.toUpperCase().trim();
    if (_users.containsKey(id)) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('student_id', id);
      state = AuthState(isLoggedIn: true, user: _users[id]);
      return true;
    } else {
      state = state.copyWith(isLoading: false, error: 'Invalid Student ID. Try "DEMO" to explore!');
      return false;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('student_id');
    state = const AuthState();
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) => AuthNotifier());
