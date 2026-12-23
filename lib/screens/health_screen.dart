import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/app_constants.dart';
import '../widgets/app_scaffold.dart';
import 'profile_screen.dart';
import 'symptom_chat_screen.dart';
import 'vets_screen.dart';
import 'visible_condition_scan_screen.dart';

class HealthScreen extends StatelessWidget {
  const HealthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      backgroundColor: const Color(0xFFEDF3FE),
      cornerRadius: 30,
      child: Stack(
        children: [
          Positioned.fill(
            bottom: 84,
            child: SingleChildScrollView(
              child: SizedBox(
                height: 548,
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
                      height: 86,
                      child: _CareCard(),
                    ),
                    Positioned(
                      left: 24,
                      top: 269,
                      width: 244,
                      child: Column(
                        children: [
                          _HealthOption(
                            icon: 'assets/figma/messages_square.svg',
                            title: 'Symptom chat',
                            subtitle: 'A short, guided questionnaire',
                            onTap: () => Navigator.of(context).push<void>(
                              MaterialPageRoute<void>(
                                builder: (_) => const SymptomChatScreen(),
                              ),
                            ),
                          ),
                          const SizedBox(height: 9),
                          _HealthOption(
                            icon: 'assets/figma/scan_line.svg',
                            title: 'Visible-condition scan',
                            subtitle: 'Skin, coat & external issues only',
                            onTap: () => Navigator.of(context).push<void>(
                              MaterialPageRoute<void>(
                                builder: (_) =>
                                    const VisibleConditionScanScreen(),
                              ),
                            ),
                          ),
                          const SizedBox(height: 9),
                          _HealthOption(
                            icon: 'assets/figma/map_pin.svg',
                            title: 'Nearby care',
                            subtitle: 'Find a clinic with a veterinarian',
                            onTap: () => showMessage(
                              context,
                              'Nearby care belum tersedia.',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            bottom: 0,
            width: 292,
            height: 84,
            child: _HealthBottomNavigation(
              onProfileTap: () {
                Navigator.of(context).push<void>(
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        const UserProfileScreen(initialFullName: 'User'),
                  ),
                );
              },
              onVetsTap: () {
                Navigator.of(context).push<void>(
                  MaterialPageRoute<void>(builder: (_) => const VetsScreen()),
                );
              },
            ),
          ),
        ],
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
                'Pet Health',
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
          'A little help for your little companion.',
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
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your name',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: ink,
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                    height: 1,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Persian · Male · 2 years',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Color(0xFF655F79),
                    fontSize: 10,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          SvgPicture.asset(
            'assets/figma/chevron_down.svg',
            width: 14,
            height: 14,
          ),
        ],
      ),
    );
  }
}

class _CareCard extends StatelessWidget {
  const _CareCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF3E8FF),
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'My pet is sick',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: ink,
              fontSize: 18,
              fontWeight: FontWeight.w900,
              height: 1.35,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Not sure where to start? Tell us what you’ve noticed about Arthur.',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Color(0xFF655F79),
              fontSize: 11,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}

class _HealthOption extends StatelessWidget {
  const _HealthOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final String icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 58,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            SvgPicture.asset(icon, width: 23, height: 23),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: ink,
                      fontSize: 13,
                      fontWeight: FontWeight.w900,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF655F79),
                      fontSize: 11,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
            SvgPicture.asset(
              'assets/figma/chevron_right.svg',
              width: 14,
              height: 14,
            ),
          ],
        ),
      ),
    );
  }
}

class _HealthBottomNavigation extends StatelessWidget {
  const _HealthBottomNavigation({
    required this.onProfileTap,
    required this.onVetsTap,
  });

  final VoidCallback onProfileTap;
  final VoidCallback onVetsTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Color(0x1F563273),
            offset: Offset(0, -4),
            blurRadius: 8,
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 8,
            top: 7,
            width: 52,
            height: 60,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => Navigator.of(context).maybePop(),
              child: Stack(
                children: [
                  Positioned(
                    left: 16,
                    top: 5,
                    width: 20,
                    height: 19,
                    child: SvgPicture.asset(
                      'assets/figma/home_icon.svg',
                      width: 20,
                      height: 19,
                    ),
                  ),
                  const Positioned(
                    left: 0,
                    top: 37,
                    width: 52,
                    child: Text(
                      'Home',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF756B86),
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 64,
            top: 7,
            width: 52,
            height: 60,
            child: Stack(
              children: [
                Positioned(
                  left: 5,
                  top: 0,
                  width: 42,
                  height: 31,
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3E8FF),
                      borderRadius: BorderRadius.circular(13),
                    ),
                  ),
                ),
                Positioned(
                  left: 15,
                  top: 5,
                  width: 22,
                  height: 22,
                  child: SvgPicture.asset(
                    'assets/figma/heart_pulse.svg',
                    width: 22,
                    height: 22,
                  ),
                ),
                const Positioned(
                  left: 0,
                  top: 37,
                  width: 52,
                  child: Text(
                    'Health',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF7429B2),
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 120,
            top: 7,
            width: 52,
            height: 60,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  left: -8,
                  top: -27,
                  width: 68,
                  height: 68,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Color(0xFFEDF3FE),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: const BoxDecoration(
                        color: Color(0xFFB76BEE),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x42A558DE),
                            offset: Offset(0, 5),
                            blurRadius: 5,
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: SvgPicture.asset(
                        'assets/figma/navbar_camera.svg',
                        width: 28,
                        height: 28,
                      ),
                    ),
                  ),
                ),
                const Positioned(
                  left: 0,
                  top: 42,
                  width: 52,
                  child: Text(
                    'Scan',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF7429B2),
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                      height: 1.35,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 176,
            top: 7,
            width: 52,
            height: 60,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onVetsTap,
              child: Stack(
                children: [
                  Positioned(
                    left: 15,
                    top: 5,
                    width: 22,
                    height: 22,
                    child: SvgPicture.asset(
                      'assets/figma/map_pin1.svg',
                      width: 22,
                      height: 22,
                    ),
                  ),
                  const Positioned(
                    left: 0,
                    top: 37,
                    width: 52,
                    child: Text(
                      'Vets',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF756B86),
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 232,
            top: 7,
            width: 52,
            height: 60,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onProfileTap,
              child: Stack(
                children: [
                  Positioned(
                    left: 22,
                    top: 5,
                    width: 7,
                    height: 7,
                    child: SvgPicture.asset(
                      'assets/figma/ellipse.svg',
                      width: 7,
                      height: 7,
                    ),
                  ),
                  Positioned(
                    left: 16,
                    top: 18,
                    width: 20,
                    height: 9,
                    child: SvgPicture.asset(
                      'assets/figma/profile_shoulders.svg',
                      width: 20,
                      height: 9,
                    ),
                  ),
                  const Positioned(
                    left: 0,
                    top: 37,
                    width: 52,
                    child: Text(
                      'Profile',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF756B86),
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
