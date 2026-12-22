import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/app_constants.dart';
import '../widgets/app_scaffold.dart';

class VisibleConditionScanReviewScreen extends StatelessWidget {
  const VisibleConditionScanReviewScreen({super.key, required this.photoPath});

  final String photoPath;

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      backgroundColor: const Color(0xFFEDF3FE),
      cornerRadius: 30,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.of(context).maybePop(),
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
                    'Review skin scan',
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
              'Arthur · Illustrative demo result',
              style: TextStyle(
                color: Color(0xFF655F79),
                fontSize: 11,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              height: 126,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: const Color(0xFF41CDBD),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.file(
                    File(photoPath),
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => const ColoredBox(
                      color: Color(0xFF41CDBD),
                      child: Center(
                        child: Icon(Icons.pets, color: Colors.white, size: 48),
                      ),
                    ),
                  ),
                  const IgnorePointer(
                    child: CustomPaint(painter: _ReviewAreaGuidePainter()),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () => Navigator.of(context).maybePop(),
              behavior: HitTestBehavior.opaque,
              child: const Text(
                'Retake photo',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: purple,
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  height: 1.35,
                ),
              ),
            ),
            const SizedBox(height: 12),
            const _ObservationCard(),
            const SizedBox(height: 8),
            const _SafetyNotice(),
            const SizedBox(height: 8),
            const Text(
              'Arrange a vet check. Avoid new skin products and human medicines.',
              style: TextStyle(
                color: Color(0xFF655F79),
                fontSize: 12,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 8),
            _RecommendedCare(
              onDirections: () =>
                  showMessage(context, 'Directions belum tersedia.'),
              onBookVisit: () =>
                  showMessage(context, 'Booking kunjungan belum tersedia.'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ObservationCard extends StatelessWidget {
  const _ObservationCard();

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
            'Illustrative observations',
            style: TextStyle(
              color: ink,
              fontSize: 13,
              fontWeight: FontWeight.w900,
              height: 1.35,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Sample: redness & patchy fur. Mascot art is not a medical photo.',
            style: TextStyle(
              color: Color(0xFF655F79),
              fontSize: 12,
              height: 1.35,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Possible skin irritation',
            style: TextStyle(
              color: ink,
              fontSize: 16,
              fontWeight: FontWeight.w900,
              height: 1.35,
            ),
          ),
        ],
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
              'Photo screening only, not a diagnosis. A vet must confirm the cause.',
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

class _ReviewAreaGuidePainter extends CustomPainter {
  const _ReviewAreaGuidePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    final rect = Rect.fromLTWH(
      size.width / 2 - 37,
      size.height / 2 - 32,
      74,
      64,
    );
    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(rect, const Radius.circular(13)));

    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        canvas.drawPath(metric.extractPath(distance, distance + 5), paint);
        distance += 9;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
