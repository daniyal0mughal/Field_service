import 'package:field_service/auth/auth_controller.dart';
import 'package:field_service/auth/role_dashboard_router.dart';

import 'package:field_service/auth/widgets/auth_widgets.dart';
import 'package:field_service/theme/app_theme.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController(text: 'secureops');
  final _authController = AuthController();
  bool _obscurePassword = true;
  bool _isLoading = false;
  String _selectedRole = 'technician'; // Default selectedRole ;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signUp(BuildContext context) async {
    setState(() => _isLoading = true);
    try {
      await _authController.signUp(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
        role: _selectedRole,
        phoneNumber: _phoneController.text.trim(),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Sign up successful')));
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const RoleDashboardRouter()),
      );
    } catch (error) {
      final message = AuthController.errorMessage(error);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'CENTRAL_COMMAND_REGISTRATION',
            style: TextStyle(
              color: AppColors.muted,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 34),
          GlassPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Encrypted Sign Up',
                  style: TextStyle(
                    color: AppColors.onSurface,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Provision a secure identity',
                  style: TextStyle(
                    color: AppColors.onSurfaceVariant,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 24),
                const FieldLabel('SELECT_ROLE'),
                const SizedBox(height: 9),
                _RoleSelector(
                  selectedRole: _selectedRole,
                  onRoleChanged: (role) {
                    setState(() => _selectedRole = role);
                  },
                ),
                const SizedBox(height: 18),
                const FieldLabel('OPERATOR_NAME'),
                const SizedBox(height: 9),
                AuthField(
                  controller: _nameController,
                  icon: Icons.badge_outlined,
                ),
                const SizedBox(height: 18),
                const FieldLabel('IDENTIFIER_ID'),
                const SizedBox(height: 9),
                AuthField(
                  controller: _emailController,
                  icon: Icons.alternate_email,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 18),
                const FieldLabel('PHONE_NUMBER'),
                const SizedBox(height: 9),
                AuthField(
                  controller: _phoneController,
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 18),
                const FieldLabel('SECURITY_KEY'),
                const SizedBox(height: 9),
                AuthField(
                  controller: _passwordController,
                  icon: Icons.lock_outline,
                  obscureText: _obscurePassword,
                  suffix: IconButton(
                    onPressed: () {
                      setState(() => _obscurePassword = !_obscurePassword);
                    },
                    tooltip: _obscurePassword ? 'Show key' : 'Hide key',
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: AppColors.subtleIcon,
                      size: 21,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                PrimaryAuthButton(
                  label: _isLoading ? 'CREATING...' : 'CREATE_ACCESS_KEY',
                  icon: Icons.key_outlined,
                  onPressed: _isLoading ? null : () => _signUp(context),
                ),
                const SizedBox(height: 26),
                const OrDivider(),
                const SizedBox(height: 22),
                TextButton.icon(
                  onPressed: _isLoading
                      ? null
                      : () => Navigator.of(context).maybePop(),
                  icon: const Icon(Icons.arrow_back, size: 16),
                  label: const Text('RETURN_TO_LOGIN'),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    foregroundColor: AppColors.link,
                    textStyle: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RoleSelector extends StatelessWidget {
  const _RoleSelector({
    required this.selectedRole,
    required this.onRoleChanged,
  });

  final String selectedRole;
  final ValueChanged<String> onRoleChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _RoleButton(
            label: 'TECHNICIAN',
            icon: Icons.build_outlined,
            isSelected: selectedRole == 'technician',
            onTap: () => onRoleChanged('technician'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _RoleButton(
            label: 'CUSTOMER',
            icon: Icons.person_outlined,
            isSelected: selectedRole == 'customer',
            onTap: () => onRoleChanged('customer'),
          ),
        ),
      ],
    );
  }
}

class _RoleButton extends StatelessWidget {
  const _RoleButton({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final selectedColor = isSelected
        ? AppColors.surfaceTint
        : AppColors.iconMuted;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: isSelected
                ? AppColors.surfaceTint
                : Colors.white.withOpacity(0.2),
            width: isSelected ? 2 : 1,
          ),
          color: isSelected
              ? AppColors.surfaceTint.withOpacity(0.1)
              : AppColors.fieldFill.withOpacity(0.5),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: selectedColor, size: 24),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                color: selectedColor,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
