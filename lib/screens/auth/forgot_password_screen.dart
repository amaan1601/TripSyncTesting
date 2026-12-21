import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../widgets/compass_pin_logo.dart';
import '../../widgets/primary_button.dart';

/// Forgot Password Screen
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  bool _isLoading = false;
  bool _emailSent = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _handleReset() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      await Future.delayed(const Duration(milliseconds: 1200));

      if (mounted) {
        setState(() {
          _isLoading = false;
          _emailSent = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reset Password'),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(
                  child: CompassPinLogo(
                    iconSize: 44,
                    fontSize: 24,
                  ),
                ),
                const SizedBox(height: 28),

                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.paperBackground,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.borders),
                  ),
                  child: _emailSent
                      ? Column(
                          children: [
                            const Icon(
                              Icons.mark_email_read_outlined,
                              size: 54,
                              color: AppColors.forestGreen,
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Reset Link Sent!',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppColors.brownText,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'We sent password recovery instructions to:\n${_emailController.text}',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 14,
                                color: AppColors.mutedText,
                              ),
                            ),
                            const SizedBox(height: 24),
                            PrimaryButton(
                              text: 'Return to Login',
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                            ),
                          ],
                        )
                      : Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Forgot Password',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.brownText,
                                ),
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                "Enter your registered email address and we'll send you instructions to reset your password.",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: AppColors.mutedText,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 20),

                              TextFormField(
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                textInputAction: TextInputAction.done,
                                onFieldSubmitted: (_) => _handleReset(),
                                decoration: const InputDecoration(
                                  labelText: 'Email Address',
                                  hintText: 'alex@example.com',
                                  prefixIcon: Icon(Icons.email_outlined, size: 20),
                                ),
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'Please enter your email';
                                  }
                                  if (!RegExp(
                                          r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                                      .hasMatch(value.trim())) {
                                    return 'Enter a valid email address';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 20),

                              PrimaryButton(
                                text: 'Send Reset Link',
                                onPressed: _handleReset,
                                isLoading: _isLoading,
                              ),
                            ],
                          ),
                        ),
                ),
                const SizedBox(height: 20),

                if (!_emailSent)
                  Center(
                    child: TextButton.icon(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      icon: const Icon(Icons.arrow_back, size: 18),
                      label: const Text('Back to Login'),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
