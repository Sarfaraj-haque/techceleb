import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../config/extension/responsive_ext.dart';
import '../../../../config/theme/app_theme.dart';
import '../../../../config/widgets/app_button.dart';
import '../../../../config/widgets/app_text_field.dart';

class LoginForm extends StatefulWidget {
  final bool obscure;
  final VoidCallback onToggleObscure;
  final VoidCallback onLogin;

  const LoginForm({
    super.key,
    required this.obscure,
    required this.onToggleObscure,
    required this.onLogin,
  });

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  bool _rememberMe = true;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        const Text(
          'Sign in',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
          ),
        ),
        SizedBox(height: 20.h),

        // Email Field
        const AppTextField(
          hint: 'abc@email.com',
          prefixIcon: Icons.mail_outline,
          keyboardType: TextInputType.emailAddress,
        ),
        SizedBox(height: 20.h),
        AppTextField(
          hint: 'Password',
          prefixIcon: Icons.lock_outline_rounded,
          obscureText: widget.obscure,
          suffixIcon: widget.obscure
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
          onSuffixTap: widget.onToggleObscure,
        ),
        SizedBox(height: 20.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Transform.scale(
                  scale: 0.7,
                  child: CupertinoSwitch(
                    value: _rememberMe,
                    activeTrackColor: const Color(0xFF5D5FEF),
                    onChanged: (v) => setState(() => _rememberMe = v),
                  ),
                ),
                const Text(
                  'Remember Me',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF1A1A1A),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            TextButton(
              onPressed: () {},
              child: const Text(
                'Forgot Password?',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF1A1A1A),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 32.h),
        // Sign In Button
        AppButton(
          text: 'Sign In',
          onTap: widget.onLogin,
        ),
      ],
    );
  }
}
