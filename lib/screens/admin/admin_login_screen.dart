import 'package:flutter/material.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_constants.dart';
import '../../core/theme/app_text_styles.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_textfield.dart';
import '../../widgets/custom_appbar.dart';

class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({Key? key}) : super(key: key);

  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'Admin Portal Login'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Center(
                child: Container(
                  padding: const EdgeInsets.all(AppConstants.paddingLarge),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.08),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.admin_panel_settings_rounded,
                    size: 56,
                    color: AppColors.primary,
                  ),
                ),
              ),
              AppConstants.spaceXL,
              Text(
                'Administrator Access',
                style: AppTextStyles.h2,
              ),
              const SizedBox(height: 8),
              Text(
                'Please sign in with administrator credentials to manage library seats, view student registrations, and monitor shifts.',
                style: AppTextStyles.bodyMedium,
              ),
              AppConstants.spaceXL,
              
              // Username
              AppTextField(
                label: 'Admin Username',
                hintText: 'Enter username (demo: admin)',
                controller: _usernameController,
                prefixIcon: Icons.lock_person_rounded,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter username';
                  }
                  return null;
                },
              ),
              AppConstants.spaceM,
              
              // Password
              AppTextField(
                label: 'Password',
                hintText: 'Enter password (demo: admin123)',
                controller: _passwordController,
                obscureText: _obscurePassword,
                prefixIcon: Icons.key_rounded,
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                    color: AppColors.textLight,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter password';
                  }
                  return null;
                },
              ),
              AppConstants.spaceXL,
              
              AppButton(
                text: 'Sign In',
                icon: Icons.login_rounded,
                isLoading: _isLoading,
                onPressed: () async {
                  if (_formKey.currentState?.validate() ?? false) {
                    final navigator = Navigator.of(context);
                    final scaffoldMessenger = ScaffoldMessenger.of(context);
                    
                    setState(() {
                      _isLoading = true;
                    });
                    
                    // Simulate auth check
                    await Future.delayed(const Duration(milliseconds: 1000));
                    
                    setState(() {
                      _isLoading = false;
                    });

                    final user = _usernameController.text.trim();
                    final pass = _passwordController.text;

                    if (user == 'admin' && pass == 'admin123') {
                      if (mounted) {
                        navigator.pushReplacementNamed(
                          AppRoutes.adminDashboard,
                        );
                      }
                    } else {
                      if (mounted) {
                        scaffoldMessenger.showSnackBar(
                          const SnackBar(
                            content: Text('Invalid username or password (demo: admin / admin123)'),
                            backgroundColor: AppColors.error,
                          ),
                        );
                      }
                    }
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
