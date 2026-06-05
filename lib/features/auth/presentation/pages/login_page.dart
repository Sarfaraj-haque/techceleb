import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:techcelebso/config/extension/responsive_ext.dart';
import 'package:techcelebso/config/router/router_const.dart';

import '../../../../config/theme/app_theme.dart';
import '../widgets/login_form.dart';
import '../widgets/social_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _obscurePassword = true;
  final String logo = "assets/png/logo.png";

  void _goToHome() {
    context.goNamed(RouteConst.homeName);
  }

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
              LoginForm(
                obscure: _obscurePassword,
                onToggleObscure: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
                onLogin: _goToHome,
              ),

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
                    "Don't have an account? ",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      context.goNamed(RouteConst.signUpName);
                      // Navigate to Sign Up
                    },
                    child: const Text(
                      'Sign up',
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
