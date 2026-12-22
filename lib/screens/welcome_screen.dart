import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/app_constants.dart';
import '../widgets/app_scaffold.dart';
import 'sign_in_screen.dart';
import 'sign_up_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  void _open(BuildContext context, Widget screen) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      backgroundColor: const Color(0xFFEDF3FE),
      child: Stack(
        children: [
          Positioned(
            left: -43,
            top: -88,
            width: 242,
            height: 222,
            child: SvgPicture.asset('assets/figma/welcome_shape_corner.svg'),
          ),
          Positioned(
            left: 319,
            top: 31,
            width: 148,
            height: 145,
            child: SvgPicture.asset('assets/figma/welcome_shape_large.svg'),
          ),
          Positioned(
            left: 210,
            top: 34,
            width: 83,
            height: 83,
            child: SvgPicture.asset('assets/figma/welcome_shape_small.svg'),
          ),
          const Positioned(
            left: 36,
            top: 158,
            width: 220,
            child: _WelcomeMessage(),
          ),
          Positioned(
            left: 36,
            top: 313,
            width: 220,
            child: Column(
              children: [
                _WelcomeButton(
                  label: 'Sign In',
                  onPressed: () {
                    _open(context, const SignInScreen());
                  },
                ),
                const SizedBox(height: 12),
                _WelcomeButton(
                  label: 'Sign Up',
                  outlined: true,
                  onPressed: () {
                    _open(context, const SignUpScreen());
                  },
                ),
              ],
            ),
          ),
          Positioned(
            left: 30,
            top: 448,
            width: 232,
            height: 170.588,
            child: SvgPicture.asset('assets/figma/welcome_cat.svg'),
          ),
        ],
      ),
    );
  }
}

class _WelcomeMessage extends StatelessWidget {
  const _WelcomeMessage();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'BulKu',
          style: TextStyle(
            color: ink,
            fontSize: 28,
            height: 1.07,
            fontWeight: FontWeight.w900,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Perawatan hewan jadi lebih\n'
          'mudah dan menyenangkan.',
          style: TextStyle(color: Color(0xFF868397), fontSize: 16, height: 1.3),
        ),
      ],
    );
  }
}

class _WelcomeButton extends StatelessWidget {
  const _WelcomeButton({
    required this.label,
    required this.onPressed,
    this.outlined = false,
  });

  final String label;
  final VoidCallback onPressed;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final style = ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(Size(220, 48)),
      padding: const WidgetStatePropertyAll(EdgeInsets.zero),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: outlined
              ? const BorderSide(color: purple, width: 2)
              : BorderSide.none,
        ),
      ),
      backgroundColor: WidgetStatePropertyAll(
        outlined ? Colors.transparent : purple,
      ),
      foregroundColor: const WidgetStatePropertyAll(Color(0xFFFFFFFF)),
      overlayColor: WidgetStatePropertyAll(
        Colors.white.withValues(alpha: 0.12),
      ),
    );

    return SizedBox(
      width: 220,
      height: 48,
      child: TextButton(
        onPressed: onPressed,
        style: style.copyWith(
          foregroundColor: WidgetStatePropertyAll(
            outlined ? purple : Colors.white,
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ),
      ),
    );
  }
}
