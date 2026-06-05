import 'package:flutter/material.dart';
import 'package:techcelebso/config/theme/app_theme.dart';
import 'package:techcelebso/config/widgets/barrel_file.dart';

import '../../../../config/extension/responsive_ext.dart';
import '../../../../config/widgets/app_button.dart';

class SignUpForm extends StatelessWidget {
  final bool obscurePass;
  final bool obscureConfirm;
  final VoidCallback onTogglePass;
  final VoidCallback onToggleConfirm;
  final VoidCallback onSignUp;

  const SignUpForm({
    super.key,
    required this.obscurePass,
    required this.obscureConfirm,
    required this.onTogglePass,
    required this.onToggleConfirm,
    required this.onSignUp,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          const Text(
            'Sign up',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary,
            ),
          ),
          SizedBox(height: 20.h),
          const AppTextField(
            hint: 'Full name',
            prefixIcon: Icons.person_outline_rounded,
          ),
          const SizedBox(height: 12),
          const AppTextField(
            hint: 'Email address',
            prefixIcon: Icons.mail_outline_rounded,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 12),
          AppTextField(
            hint: 'Password',
            prefixIcon: Icons.lock_outline_rounded,
            obscureText: obscurePass,
            suffixIcon: obscurePass
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            onSuffixTap: onTogglePass,
          ),
          const SizedBox(height: 12),
          AppTextField(
            hint: 'Confirm Password',
            prefixIcon: Icons.lock_outline_rounded,
            obscureText: obscurePass,
            suffixIcon: obscurePass
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            onSuffixTap: onTogglePass,
          ),
          const SizedBox(height: 20),
          AppButton(
            text: 'Sign Up',
            onTap: onSignUp,
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text(
              'By signing up, you agree to our Terms & Privacy Policy',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppTheme.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
