import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/app_constants.dart';
import '../services/google_auth_service.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/auth_widgets.dart';
import 'sign_in_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmationController = TextEditingController();

  bool _passwordVisible = false;
  bool _confirmationVisible = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmationController.dispose();
    super.dispose();
  }

  void _submit() {
    String? message;

    if (_nameController.text.trim().isEmpty) {
      message = 'Enter your name to continue.';
    } else if (!isValidEmail(_emailController.text)) {
      message = 'Enter a valid email address.';
    } else if (_passwordController.text.length < 6) {
      message = 'Use a password with at least 6 characters.';
    } else if (_passwordController.text != _confirmationController.text) {
      message = 'Your passwords do not match.';
    }

    if (message != null) {
      showMessage(context, message);
      return;
    }

    showMessage(
      context,
      'Email and password registration is not connected yet.',
    );
  }

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      backgroundColor: lavender,
      cornerRadius: 30,
      resizeToAvoidBottomInset: false,
      child: Stack(
        children: [
          Positioned(
            left: 62,
            top: 32,
            width: 168,
            height: 130.82,
            child: SvgPicture.asset('assets/figma/signup_cat.svg'),
          ),
          const Positioned(
            left: 24,
            top: 172.82,
            width: 244,
            child: Text(
              'Create account',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: ink,
                fontSize: 26,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          const Positioned(
            left: 24,
            top: 213,
            width: 244,
            child: Text(
              'A little care starts here.',
              textAlign: TextAlign.center,
              style: TextStyle(color: purpleText, fontSize: 12),
            ),
          ),
          Positioned(
            left: 24,
            top: 243.82,
            width: 244,
            child: Column(
              children: [
                DesignTextField(
                  controller: _nameController,
                  hint: 'Your Name',
                  height: 44,
                  horizontalPadding: 16,
                  fontSize: 14,
                ),
                const SizedBox(height: 10),
                DesignTextField(
                  controller: _emailController,
                  hint: 'Email',
                  height: 44,
                  horizontalPadding: 16,
                  fontSize: 14,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 10),
                DesignTextField(
                  controller: _passwordController,
                  hint: 'Password',
                  height: 44,
                  horizontalPadding: 16,
                  fontSize: 14,
                  obscureText: !_passwordVisible,
                  suffix: PasswordVisibilityButton(
                    visible: _passwordVisible,
                    onPressed: () {
                      setState(() {
                        _passwordVisible = !_passwordVisible;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 10),
                DesignTextField(
                  controller: _confirmationController,
                  hint: 'Confirm Password',
                  height: 44,
                  horizontalPadding: 16,
                  fontSize: 14,
                  obscureText: !_confirmationVisible,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _submit(),
                  suffix: PasswordVisibilityButton(
                    visible: _confirmationVisible,
                    onPressed: () {
                      setState(() {
                        _confirmationVisible = !_confirmationVisible;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 24,
            top: 461,
            width: 244,
            height: 44,
            child: SocialButtons(
              facebookAsset: 'assets/figma/signup_facebook.svg',
              onPressed: (provider) {
                if (provider == 'Google') {
                  signInWithGoogle(context);
                } else {
                  showMessage(context, 'Facebook sign-up belum diaktifkan.');
                }
              },
            ),
          ),
          Positioned(
            left: 24,
            top: 516,
            width: 244,
            height: 48,
            child: PrimaryButton(
              label: 'Sign Up',
              height: 48,
              borderRadius: 30,
              onPressed: _submit,
            ),
          ),
          Positioned(
            left: 24,
            top: 580,
            width: 244,
            height: 20,
            child: InlineNavigation(
              leadingText: 'Already have an account? ',
              actionText: 'Login',
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const SignInScreen()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
