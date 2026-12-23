import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ChatbotSymbol extends StatelessWidget {
  const ChatbotSymbol({super.key, this.size = 26});

  final double size;

  @override
  Widget build(BuildContext context) {
    final small = size <= 18;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SvgPicture.asset(
            small
                ? 'assets/figma/chatbot_speech_small.svg'
                : 'assets/figma/chatbot_speech.svg',
            width: size,
            height: size,
          ),
          SvgPicture.asset(
            small
                ? 'assets/figma/chatbot_paw_small.svg'
                : 'assets/figma/chatbot_paw.svg',
            width: size * 0.46,
            height: size * 0.46,
          ),
        ],
      ),
    );
  }
}
