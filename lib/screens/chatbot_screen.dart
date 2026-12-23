import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/app_constants.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/chatbot_symbol.dart';

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final _messageController = TextEditingController();
  final _messages = <_ChatMessage>[
    const _ChatMessage(
      text: 'Hi, fathrev! How can I help with Arthur today?',
      assistant: true,
    ),
    const _ChatMessage(
      text: 'How can I make playtime more fun for Arthur?',
      assistant: false,
    ),
    const _ChatMessage(
      text:
          'Try a little treasure hunt\n\nHide a favorite toy in an easy spot '
          'and let Arthur sniff it out. Start nearby, then try a new hiding '
          'place once Arthur gets the hang of it.',
      assistant: true,
      title: 'Try a little treasure hunt',
    ),
  ];

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _send(String text) {
    final message = text.trim();
    if (message.isEmpty) {
      return;
    }

    setState(() {
      _messages.add(_ChatMessage(text: message, assistant: false));
      _messageController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      backgroundColor: const Color(0xFFEDF3FE),
      cornerRadius: 30,
      resizeToAvoidBottomInset: false,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(14, 30, 20, 16),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Color(0xFFE4E2EF))),
            ),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.of(context).maybePop(),
                  child: SvgPicture.asset(
                    'assets/figma/chat_back.svg',
                    width: 20,
                    height: 20,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 42,
                  height: 42,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF3E8FF),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: const ChatbotSymbol(size: 26),
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Pet Chatbot',
                        style: TextStyle(
                          color: ink,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          height: 22 / 18,
                        ),
                      ),
                      Text(
                        'Pet care assistant',
                        style: TextStyle(
                          color: Color(0xFF655F79),
                          fontSize: 12,
                          height: 16 / 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 19, 16, 17),
                    children: [
                      Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 11,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE2E8F7),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'Today',
                            style: TextStyle(
                              color: Color(0xFF655F79),
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      for (final message in _messages) ...[
                        _MessageRow(message: message),
                        const SizedBox(height: 16),
                      ],
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 17),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Keep the conversation going',
                        style: TextStyle(
                          color: Color(0xFF655F79),
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          _ReplyChip(
                            label: 'Indoor games',
                            onTap: () => _send('Indoor games'),
                          ),
                          const SizedBox(width: 8),
                          _ReplyChip(
                            label: 'Make a play plan',
                            onTap: () => _send('Make a play plan'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.fromLTRB(
              16,
              12,
              16,
              8 + MediaQuery.viewInsetsOf(context).bottom,
            ),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFE4E2EF))),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 46,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8F7FC),
                          border: Border.all(color: const Color(0xFFE4E2EF)),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        alignment: Alignment.centerLeft,
                        child: TextField(
                          controller: _messageController,
                          onSubmitted: _send,
                          style: const TextStyle(color: ink, fontSize: 13),
                          decoration: const InputDecoration(
                            hintText: 'Type a message…',
                            hintStyle: TextStyle(
                              color: Color(0xFF655F79),
                              fontSize: 13,
                            ),
                            border: InputBorder.none,
                            isDense: true,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: 46,
                      height: 46,
                      child: ElevatedButton(
                        onPressed: () => _send(_messageController.text),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF803AC1),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: SvgPicture.asset(
                          'assets/figma/send_arrow.svg',
                          width: 20,
                          height: 20,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 13),
                const Text(
                  'For medical advice, contact your vet.',
                  style: TextStyle(color: Color(0xFF655F79), fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatMessage {
  const _ChatMessage({required this.text, required this.assistant, this.title});

  final String text;
  final bool assistant;
  final String? title;
}

class _MessageRow extends StatelessWidget {
  const _MessageRow({required this.message});

  final _ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final bubble = Container(
      width: message.assistant ? 214 : 191,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        color: message.assistant ? Colors.white : const Color(0xFFEBDCFA),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(message.assistant ? 5 : 16),
          topRight: Radius.circular(message.assistant ? 16 : 5),
          bottomLeft: const Radius.circular(16),
          bottomRight: const Radius.circular(16),
        ),
      ),
      child: message.title == null
          ? Text(
              message.text,
              style: const TextStyle(color: ink, fontSize: 13, height: 18 / 13),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  message.title!,
                  style: const TextStyle(
                    color: ink,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    height: 18 / 13,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  message.text.split('\n\n').last,
                  style: const TextStyle(
                    color: ink,
                    fontSize: 13,
                    height: 18 / 13,
                  ),
                ),
              ],
            ),
    );

    if (!message.assistant) {
      return Align(alignment: Alignment.centerRight, child: bubble);
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 26,
          height: 26,
          decoration: const BoxDecoration(
            color: Color(0xFFF3E8FF),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const ChatbotSymbol(size: 18),
        ),
        const SizedBox(width: 8),
        bubble,
      ],
    );
  }
}

class _ReplyChip extends StatelessWidget {
  const _ReplyChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Color(0xFFE3D5F1)),
        borderRadius: BorderRadius.circular(18),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Text(
            label,
            style: const TextStyle(
              color: Color(0xFF7434AC),
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}
