import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/app_constants.dart';
import '../models/care_provider.dart';
import '../widgets/app_scaffold.dart';
import 'directions_screen.dart';
import 'urgent_care_screen.dart';
import 'vet_booking_confirmation_screen.dart';

class SymptomAssessmentResultScreen extends StatelessWidget {
  const SymptomAssessmentResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      backgroundColor: const Color(0xFFEDF3FE),
      cornerRadius: 30,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _PageHeading(onBack: () => Navigator.of(context).maybePop()),
              const SizedBox(height: 8),
              const _WhatYouSharedCard(),
              const SizedBox(height: 8),
              const _PossibilityCard(),
              const SizedBox(height: 8),
              const _SafetyNotice(),
              const SizedBox(height: 8),
              const _NextSteps(),
              const SizedBox(height: 8),
              _RecommendedCare(
                onDirections: () {
                  Navigator.of(context).push<void>(
                    MaterialPageRoute<void>(
                      builder: (_) => DirectionsScreen(
                        provider: CareProviderData.providers.first,
                      ),
                    ),
                  );
                },
                onBookVisit: () {
                  Navigator.of(context).push<void>(
                    MaterialPageRoute<void>(
                      builder: (_) => VetBookingConfirmationScreen(
                        provider: CareProviderData.providers.first,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).push<void>(
                    MaterialPageRoute<void>(
                      builder: (_) => const UrgentCareScreen(),
                    ),
                  );
                },
                child: const Text(
                  'Symptoms worsening? Get urgent care →',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFC94C69),
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PageHeading extends StatelessWidget {
  const _PageHeading({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            GestureDetector(
              onTap: onBack,
              behavior: HitTestBehavior.opaque,
              child: SvgPicture.asset(
                'assets/figma/arrow_left.svg',
                width: 18,
                height: 18,
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Arthur’s check-in',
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
          'Preliminary assessment · Sample result',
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

class _WhatYouSharedCard extends StatelessWidget {
  const _WhatYouSharedCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'What you shared',
            style: TextStyle(
              color: ink,
              fontSize: 14,
              fontWeight: FontWeight.w900,
              height: 1.35,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Itchy red skin, patchy fur & more scratching for 2 days. '
            'Eating & playing normally.',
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

class _PossibilityCard extends StatelessWidget {
  const _PossibilityCard();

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
          _StatusPill(),
          SizedBox(height: 8),
          Text(
            'Possible skin irritation / dermatitis',
            style: TextStyle(
              color: ink,
              fontSize: 19,
              fontWeight: FontWeight.w900,
              height: 1.35,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Several conditions look alike. Chat cannot confirm the cause.',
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

class _StatusPill extends StatelessWidget {
  const _StatusPill();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFF3E8FF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        'Tentative possibility',
        style: TextStyle(
          color: Color(0xFF6020B7),
          fontSize: 10,
          fontWeight: FontWeight.w800,
          height: 1,
        ),
      ),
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
              'Not a diagnosis — a vet must confirm.',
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

class _NextSteps extends StatelessWidget {
  const _NextSteps();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'What to do next',
          style: TextStyle(
            color: ink,
            fontSize: 14,
            fontWeight: FontWeight.w900,
            height: 1.35,
          ),
        ),
        SizedBox(height: 6),
        Text(
          '• Arrange a veterinary skin check.\n'
          '• Note changes; avoid new products.\n'
          '• No human medicines or creams.',
          style: TextStyle(
            color: Color(0xFF655F79),
            fontSize: 12,
            height: 1.35,
          ),
        ),
      ],
    );
  }
}

class _RecommendedCare extends StatelessWidget {
  const _RecommendedCare({
    required this.onDirections,
    required this.onBookVisit,
  });

  final VoidCallback onDirections;
  final VoidCallback onBookVisit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recommended nearby vet',
          style: TextStyle(
            color: ink,
            fontSize: 12,
            fontWeight: FontWeight.w900,
            height: 1.35,
          ),
        ),
        const SizedBox(height: 7),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'PawCare Vet & Petshop',
                style: TextStyle(
                  color: ink,
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 3),
              const Text(
                '1.2 km · ★ 4.8 · Demo provider',
                style: TextStyle(
                  color: Color(0xFF655F79),
                  fontSize: 10,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 3),
              const Text(
                'Open · 08:00–21:00',
                style: TextStyle(
                  color: Color(0xFF237D68),
                  fontSize: 10,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 3),
              const Text(
                '✓ Veterinary consultation',
                style: TextStyle(
                  color: Color(0xFF6020B7),
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 3),
              Row(
                children: [
                  Expanded(
                    child: _ProviderAction(
                      label: 'Directions',
                      background: const Color(0xFFF3E8FF),
                      foreground: const Color(0xFF6020B7),
                      onTap: onDirections,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _ProviderAction(
                      label: 'Book visit',
                      background: const Color(0xFFBC76EF),
                      foreground: Colors.white,
                      onTap: onBookVisit,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProviderAction extends StatelessWidget {
  const _ProviderAction({
    required this.label,
    required this.background,
    required this.foreground,
    required this.onTap,
  });

  final String label;
  final Color background;
  final Color foreground;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 32,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: foreground,
            fontSize: 11,
            fontWeight: FontWeight.w900,
            height: 1,
          ),
        ),
      ),
    );
  }
}
