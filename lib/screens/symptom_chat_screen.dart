import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/app_constants.dart';
import '../widgets/app_scaffold.dart';
import 'symptom_assessment_result_screen.dart';

class SymptomChatScreen extends StatefulWidget {
  const SymptomChatScreen({super.key});

  @override
  State<SymptomChatScreen> createState() => _SymptomChatScreenState();
}

class _SymptomChatScreenState extends State<SymptomChatScreen> {
  bool _selectedYes = true;

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      backgroundColor: const Color(0xFFEDF3FE),
      cornerRadius: 30,
      child: SingleChildScrollView(
        child: SizedBox(
          height: canvasHeight,
          child: Stack(
            children: [
              const Positioned(
                left: 24,
                top: 32,
                width: 244,
                child: _PageHeading(),
              ),
              const Positioned(
                left: 24,
                top: 93,
                width: 244,
                height: 62,
                child: _PetIdentity(),
              ),
              const Positioned(
                left: 24,
                top: 169,
                width: 244,
                child: _ScreeningProgress(),
              ),
              const Positioned(
                left: 24,
                top: 203,
                width: 244,
                height: 48,
                child: _SafetyNotice(),
              ),
              const Positioned(
                left: 24,
                top: 265,
                width: 244,
                child: _Conversation(),
              ),
              Positioned(
                left: 24,
                top: 523,
                width: 244,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _ResponsePill(
                        label: 'Yes, none of these',
                        selected: _selectedYes,
                        onTap: () => _completeAssessment(context, true),
                      ),
                      const SizedBox(width: 6),
                      _ResponsePill(
                        label: 'No / unsure',
                        selected: !_selectedYes,
                        onTap: () => _completeAssessment(context, false),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 24,
                top: 564,
                width: 244,
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => showMessage(
                          context,
                          'Emergency help belum tersedia.',
                        ),
                        child: const Text(
                          'Emergency help',
                          style: TextStyle(
                            color: Color(0xFFC94C69),
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                            height: 1.35,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Navigator.of(context).maybePop(),
                        child: const Text(
                          'Exit check',
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            color: Color(0xFF6020B7),
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                            height: 1.35,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _completeAssessment(BuildContext context, bool selectedYes) {
    setState(() => _selectedYes = selectedYes);
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => const SymptomAssessmentResultScreen(),
      ),
    );
  }
}

class _PageHeading extends StatelessWidget {
  const _PageHeading();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            GestureDetector(
              onTap: () => Navigator.of(context).maybePop(),
              child: SvgPicture.asset(
                'assets/figma/arrow_left.svg',
                width: 18,
                height: 18,
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Symptom chat',
                style: TextStyle(
                  color: ink,
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                  height: 1,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Sample conversation · No live chatbot',
          style: TextStyle(
            color: Color(0xFF655F79),
            fontSize: 11,
            height: 1.35,
          ),
        ),
      ],
    );
  }
}

class _PetIdentity extends StatelessWidget {
  const _PetIdentity();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(13),
            child: Container(
              width: 44,
              height: 44,
              color: const Color(0xFF41CDBD),
              child: ClipRect(
                child: Stack(
                  children: [
                    Positioned(
                      left: -199.57,
                      top: -42.43,
                      width: 330,
                      height: 247.5,
                      child: Image.asset(
                        'assets/figma/home_illustration.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Arthur',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: ink,
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    height: 1.2,
                  ),
                ),
                Text(
                  'Persian · Male · 2 years',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Color(0xFF655F79),
                    fontSize: 10,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ScreeningProgress extends StatelessWidget {
  const _ScreeningProgress();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Arthur’s check-in · Step 4 of 5',
          style: TextStyle(
            color: Color(0xFF6020B7),
            fontSize: 10,
            fontWeight: FontWeight.w900,
            height: 1.35,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: 244,
          height: 4,
          decoration: BoxDecoration(
            color: const Color(0xFFE7EAFB),
            borderRadius: BorderRadius.circular(4),
          ),
          alignment: Alignment.centerLeft,
          child: Container(
            width: 185,
            height: 4,
            decoration: BoxDecoration(
              color: const Color(0xFFBC76EF),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
      ],
    );
  }
}

class _SafetyNotice extends StatelessWidget {
  const _SafetyNotice();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFE7EAFB),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset('assets/figma/info.svg', width: 16, height: 16),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'Screening only, not a diagnosis. A vet must assess Arthur.',
              style: TextStyle(
                color: Color(0xFF6020B7),
                fontSize: 11,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Conversation extends StatelessWidget {
  const _Conversation();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ChatBubble(
          text: 'What have you noticed?',
          width: 226,
          background: Colors.white,
          foreground: ink,
        ),
        SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: _ChatBubble(
            text: 'Itchy, red skin and patchy fur.',
            width: 208,
            background: Color(0xFFF3E8FF),
            foreground: Color(0xFF6020B7),
          ),
        ),
        SizedBox(height: 8),
        _ChatBubble(
          text: 'How long? Any change in behavior?',
          width: 226,
          background: Colors.white,
          foreground: ink,
        ),
        SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: _ChatBubble(
            text: '2 days. More scratching, but eating and playing as usual.',
            width: 208,
            background: Color(0xFFF3E8FF),
            foreground: Color(0xFF6020B7),
          ),
        ),
        SizedBox(height: 8),
        _ChatBubble(
          text: 'Is Arthur’s breathing normal, with no collapse, seizures or heavy bleeding?',
          width: 226,
          background: Colors.white,
          foreground: ink,
        ),
      ],
    );
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({
    required this.text,
    required this.width,
    required this.background,
    required this.foreground,
  });

  final String text;
  final double width;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        text,
        style: TextStyle(color: foreground, fontSize: 12, height: 1.35),
      ),
    );
  }
}

class _ResponsePill extends StatelessWidget {
  const _ResponsePill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF6020B7) : const Color(0xFFF3E8FF),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : const Color(0xFF6020B7),
            fontSize: 10,
            fontWeight: FontWeight.w800,
            height: 1,
          ),
        ),
      ),
    );
  }
}
