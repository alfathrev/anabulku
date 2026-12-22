import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/app_constants.dart';
import '../services/google_auth_service.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/auth_widgets.dart';
import 'sign_up_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_nameController.text.trim().isEmpty ||
        !isValidEmail(_emailController.text) ||
        _passwordController.text.isEmpty) {
      showMessage(context, 'Enter your name, a valid email, and password.');
      return;
    }

    showMessage(context, 'Email and password login is not connected yet.');
  }

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      backgroundColor: lavender,
      resizeToAvoidBottomInset: false,
      child: Stack(
        children: [
          Positioned(
            left: 24,
            top: 28,
            width: 244,
            height: 190,
            child: SvgPicture.asset('assets/figma/signin_cat.svg'),
          ),
          const Positioned(
            left: 24,
            top: 228,
            width: 244,
            child: Text(
              'Get Ready',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: ink,
                fontSize: 30,
                height: 1.1,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          Positioned(
            left: 24,
            top: 271,
            width: 244,
            child: Column(
              children: [
                DesignTextField(
                  controller: _nameController,
                  hint: 'Your Name',
                  height: 52,
                  horizontalPadding: 22,
                  fontSize: 18,
                ),
                const SizedBox(height: 10),
                DesignTextField(
                  controller: _emailController,
                  hint: 'Email',
                  height: 52,
                  horizontalPadding: 22,
                  fontSize: 18,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 10),
                DesignTextField(
                  controller: _passwordController,
                  hint: 'Password',
                  height: 52,
                  horizontalPadding: 22,
                  fontSize: 18,
                  obscureText: true,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _submit(),
                ),
              ],
            ),
          ),
          Positioned(
            left: 24,
            top: 457,
            width: 244,
            height: 44,
            child: SocialButtons(
              facebookAsset: 'assets/figma/facebook.svg',
              onPressed: (provider) {
                if (provider == 'Google') {
                  signInWithGoogle(context);
                } else {
                  showMessage(context, 'Facebook login belum diaktifkan.');
                }
              },
            ),
          ),
          Positioned(
            left: 24,
            top: 511,
            width: 244,
            height: 54,
            child: PrimaryButton(
              label: 'Login',
              height: 54,
              borderRadius: 18,
              onPressed: _submit,
            ),
          ),
          Positioned(
            left: 24,
            top: 575,
            width: 244,
            height: 20,
            child: InlineNavigation(
              leadingText: 'U don’t have a account? ',
              actionText: 'Sign Up',
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const SignUpScreen()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
