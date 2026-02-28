import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});
  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo
              Container(
                width: 72, height: 72,
                decoration: BoxDecoration(
                  color: AppTheme.primary.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(36),
                  border: Border.all(color: AppTheme.primary, width: 2),
                ),
                child: const Icon(Icons.savings_rounded, size: 36, color: AppTheme.primary),
              ),
              const SizedBox(height: 24),
              Text('CampusCoin', style: TextStyle(
                fontSize: 28, fontWeight: FontWeight.w800, color: context.textPrimary)),
              Text('Harvester', style: TextStyle(
                fontSize: 28, fontWeight: FontWeight.w800, color: AppTheme.primary)),
              const SizedBox(height: 8),
              Text('No-loss student savings', style: TextStyle(
                fontSize: 14, color: context.textSecondary)),

              const SizedBox(height: 40),

              // Input
              TextField(
                controller: _ctrl,
                style: TextStyle(color: context.textPrimary),
                decoration: InputDecoration(
                  hintText: 'Enter Student ID',
                  hintStyle: TextStyle(color: context.textHint),
                  prefixIcon: Icon(Icons.badge_outlined, color: context.textSecondary),
                  filled: true,
                  fillColor: context.cardColor,
                  border: OutlineInputBorder(
                    borderRadius: AppTheme.btnRadius,
                    borderSide: BorderSide(color: context.borderColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: AppTheme.btnRadius,
                    borderSide: BorderSide(color: context.borderColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: AppTheme.btnRadius,
                    borderSide: const BorderSide(color: AppTheme.primary, width: 1.5),
                  ),
                ),
              ),

              if (auth.error != null) ...[
                const SizedBox(height: 12),
                Text(auth.error!, style: const TextStyle(color: AppTheme.error, fontSize: 13)),
              ],

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity, height: 50,
                child: ElevatedButton(
                  onPressed: auth.isLoading
                      ? null
                      : () => ref.read(authProvider.notifier).login(_ctrl.text.trim()),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: AppTheme.btnRadius),
                    elevation: 0,
                  ),
                  child: auth.isLoading
                      ? const SizedBox(width: 22, height: 22,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                      : const Text('Sign In',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                ),
              ),

              const SizedBox(height: 16),
              Text('Try DEMO or STU001–STU003', style: TextStyle(
                fontSize: 12, color: context.textHint)),
            ],
          ),
        ),
      ),
    );
  }
}
