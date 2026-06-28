import 'package:firebase_auth/firebase_auth.dart';
import 'package:field_service/CustomerDashboard/screen/Customer_dashboard.dart';
import 'package:field_service/TectnicionDashboard/screens/Dashboard.dart';
import 'package:field_service/auth/auth_controller.dart';
import 'package:field_service/auth/screens/loginscreen.dart';
import 'package:field_service/theme/app_theme.dart';
import 'package:flutter/material.dart';

Widget dashboardForRole(String? role) {
  switch (role?.toLowerCase().trim()) {
    case 'customer':
      return const ServiceProDashboard();
    case 'technician':
      return const ServiceProJobsScreen();
    default:
      return const _RoleErrorScreen(
        message: 'Account role is missing. Please sign in again.',
      );
  }
}

class RoleDashboardRouter extends StatefulWidget {
  const RoleDashboardRouter({super.key});

  @override
  State<RoleDashboardRouter> createState() => _RoleDashboardRouterState();
}

class _RoleDashboardRouterState extends State<RoleDashboardRouter> {
  final AuthController _authController = AuthController();
  late Future<String?> _roleFuture = _authController.getCurrentUserRole();

  void _retryRoleLookup() {
    setState(() {
      _roleFuture = _authController.getCurrentUserRole();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: _roleFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const _RoleLoadingScreen();
        }

        if (snapshot.hasError) {
          return _RoleErrorScreen(
            message: AuthController.errorMessage(snapshot.error!),
            onRetry: _retryRoleLookup,
          );
        }

        return dashboardForRole(snapshot.data);
      },
    );
  }
}

class AuthStateRouter extends StatelessWidget {
  const AuthStateRouter({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: AuthController().authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const _RoleLoadingScreen();
        }

        if (snapshot.data == null) {
          return const LoginScreen();
        }

        return const RoleDashboardRouter();
      },
    );
  }
}

class _RoleLoadingScreen extends StatelessWidget {
  const _RoleLoadingScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: CircularProgressIndicator(color: AppColors.surfaceTint),
      ),
    );
  }
}

class _RoleErrorScreen extends StatelessWidget {
  const _RoleErrorScreen({required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.warning_amber_rounded,
                color: AppColors.error,
                size: 36,
              ),
              const SizedBox(height: 14),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.onSurface,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 18),
              if (onRetry != null) ...[
                FilledButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh),
                  label: const Text('TRY_AGAIN'),
                ),
                const SizedBox(height: 10),
              ],
              FilledButton.icon(
                onPressed: () async {
                  await AuthController().signOut();
                  if (!context.mounted) return;
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (_) => false,
                  );
                },
                icon: const Icon(Icons.logout),
                label: const Text('RETURN_TO_LOGIN'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
