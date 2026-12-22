import 'package:flutter/material.dart';

import '../core/app_constants.dart';

class ScreenScaffold extends StatelessWidget {
  const ScreenScaffold({
    super.key,
    required this.backgroundColor,
    required this.child,
    this.cornerRadius = 42,
    this.resizeToAvoidBottomInset = true,
  });

  final Color backgroundColor;
  final Widget child;
  final double cornerRadius;
  final bool resizeToAvoidBottomInset;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      body: SafeArea(
        child: ResponsiveFrame(
          cornerRadius: cornerRadius,
          child: ColoredBox(color: backgroundColor, child: child),
        ),
      ),
    );
  }
}

class ResponsiveFrame extends StatelessWidget {
  const ResponsiveFrame({
    super.key,
    required this.child,
    required this.cornerRadius,
  });

  final Widget child;
  final double cornerRadius;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final widthScale = constraints.maxWidth / canvasWidth;
        final heightScale = constraints.maxHeight / canvasHeight;
        final scale = (widthScale < heightScale ? widthScale : heightScale)
            .clamp(0.75, 1.45)
            .toDouble();

        final frameWidth = canvasWidth * scale;
        final frameHeight = canvasHeight * scale;
        final frame = SizedBox(
          width: frameWidth,
          height: frameHeight,
          child: FittedBox(
            fit: BoxFit.fill,
            child: SizedBox(
              width: canvasWidth,
              height: canvasHeight,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(cornerRadius),
                child: child,
              ),
            ),
          ),
        );

        if (frameHeight <= constraints.maxHeight) {
          return Center(child: frame);
        }

        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Align(alignment: Alignment.topCenter, child: frame),
          ),
        );
      },
    );
  }
}

bool isValidEmail(String email) {
  final value = email.trim();
  final atIndex = value.indexOf('@');

  return atIndex > 0 &&
      atIndex < value.length - 1 &&
      value.lastIndexOf('.') > atIndex + 1 &&
      value.lastIndexOf('.') < value.length - 1;
}

void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
