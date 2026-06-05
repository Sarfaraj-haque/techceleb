import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:techcelebso/config/extension/responsive_ext.dart';
import 'package:techcelebso/config/router/router_const.dart';
import 'package:techcelebso/features/auth/presentation/widgets/sign_up_form.dart';

import '../../../../config/theme/app_theme.dart';
import '../widgets/social_button.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  bool _obscurePassword = true;
  final String logo = "assets/png/logo.png";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgCard,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            children: [
              SizedBox(height: 60.h),
              Image.asset(logo, height: 60),
              SizedBox(height: 50.h),

              // Sign In Form
              SignUpForm(
                  obscurePass: _obscurePassword,
                  obscureConfirm: _obscurePassword,
                  onTogglePass: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                  onToggleConfirm: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                  onSignUp: () {
                    context.goNamed(RouteConst.homeName);
                  }),
              SizedBox(height: 20.h),

              // OR divider
              const Text(
                'OR',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black26,
                  letterSpacing: 1,
                ),
              ),
              SizedBox(height: 20.h),

              // Social Buttons
              SocialButton(
                label: 'Login with Google',
                icon: Image.network(
                  'https://cdn1.iconfinder.com/data/icons/google-s-logo/150/Google_Icons-09-512.png',
                  height: 24,
                ),
                onTap: () {},
              ),
              SizedBox(height: 20.h),
              SocialButton(
                label: 'Login with Facebook',
                icon: const Icon(Icons.facebook,
                    color: Color(0xFF1877F2), size: 30),
                onTap: () {},
              ),

              SizedBox(height: 30.h),

              // Footer
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Do you have an account? ",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      context.goNamed(RouteConst.loginName);
                    },
                    child: const Text(
                      'Log in',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF5D5FEF),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

// class _LinkCircle extends StatelessWidget {
//   final Color color;
//
//   const _LinkCircle({required this.color});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 12,
//       height: 12,
//       decoration: BoxDecoration(
//         color: color,
//         shape: BoxShape.circle,
//       ),
//     );
//   }
// }
