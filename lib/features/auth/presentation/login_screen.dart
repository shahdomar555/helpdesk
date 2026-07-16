import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';

import '../domain/user_model.dart';
import 'auth_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController(text: 'shahd');
  final _passwordController = TextEditingController(text: 'password123');
  UserRole _selectedRole = UserRole.employee;
  bool _isLoading = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final success = await ref.read(authProvider.notifier).login(
          _usernameController.text,
          _passwordController.text,
          _selectedRole,
        );

    setState(() => _isLoading = false);

    if (mounted) {
      if (success) {
        context.go('/dashboard');
      } else {
        final err = ref.read(authProvider).errorMessage;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(err ?? 'login_failed'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 450),
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // App Logo/Icon Icon
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.support_agent_rounded,
                      size: 48,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 24.0),
                Text(
                  'welcome_back'.tr(),
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onSurface,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8.0),
                Text(
                  'welcome_sub'.tr(),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.6),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32.0),
                
                // Form Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Role Segment Selection
                          Text(
                            'role'.tr(),
                            style: theme.textTheme.labelMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 8.0),
                          SegmentedButton<UserRole>(
                            segments: [
                              ButtonSegment<UserRole>(
                                value: UserRole.employee,
                                label: Text('employee'.tr()),
                                icon: const Icon(Icons.person),
                              ),
                              ButtonSegment<UserRole>(
                                value: UserRole.admin,
                                label: Text('admin'.tr()),
                                icon: const Icon(Icons.admin_panel_settings),
                              ),
                            ],
                            selected: {_selectedRole},
                            onSelectionChanged: (newSelection) {
                              setState(() {
                                _selectedRole = newSelection.first;
                                // Autofill appropriate usernames for demo
                                if (_selectedRole == UserRole.admin) {
                                  _usernameController.text = 'admin_user';
                                } else {
                                  _usernameController.text = 'shahd';
                                }
                              });
                            },
                          ),
                          const SizedBox(height: 20.0),

                          // Username Field
                          TextFormField(
                            controller: _usernameController,
                            decoration: InputDecoration(
                              labelText: 'username'.tr(),
                              prefixIcon: const Icon(Icons.person_outline),
                            ),
                            validator: (val) {
                              if (val == null || val.trim().isEmpty) {
                                return 'validation_required'.tr();
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16.0),

                          // Password Field
                          TextFormField(
                            controller: _passwordController,
                            obscureText: true,
                            decoration: InputDecoration(
                              labelText: 'password'.tr(),
                              prefixIcon: const Icon(Icons.lock_outline),
                            ),
                            validator: (val) {
                              if (val == null || val.isEmpty) {
                                return 'validation_required'.tr();
                              }
                              if (val.length < 6) {
                                return 'validation_min_length'.tr();
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 24.0),

                          // Login button
                          ElevatedButton(
                            onPressed: _isLoading ? null : _handleLogin,
                            child: _isLoading
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.0,
                                      color: Colors.white,
                                    ),
                                  )
                                : Text('login_button'.tr()),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16.0),
                TextButton(
                  onPressed: () => context.go('/register'),
                  child: Text('dont_have_account'.tr()),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
