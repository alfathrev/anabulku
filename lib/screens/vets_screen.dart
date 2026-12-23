import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/app_constants.dart';
import '../models/care_provider.dart';
import '../widgets/app_scaffold.dart';
import 'care_provider_screen.dart';
import 'directions_screen.dart';
import 'health_screen.dart';
import 'profile_screen.dart';

class VetsScreen extends StatefulWidget {
  const VetsScreen({super.key});

  @override
  State<VetsScreen> createState() => _VetsScreenState();
}

class _VetsScreenState extends State<VetsScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<CareProviderData> get _providers {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) {
      return CareProviderData.providers;
    }

    return CareProviderData.providers
        .where(
          (provider) =>
              provider.name.toLowerCase().contains(query) ||
              provider.services.toLowerCase().contains(query),
        )
        .toList();
  }

  void _openProvider(CareProviderData provider) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => CareProviderScreen(provider: provider),
      ),
    );
  }

  void _openDirections(CareProviderData provider) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => DirectionsScreen(provider: provider),
      ),
    );
  }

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
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _VetsHeading(),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      SvgPicture.asset(
                        'assets/figma/map_pin.svg',
                        width: 14,
                        height: 14,
                      ),
                      const SizedBox(width: 6),
                      const Expanded(
                        child: Text(
                          'Willow Square',
                          style: TextStyle(
                            color: ink,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF3E8FF),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Demo location',
                          style: TextStyle(
                            color: purple,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 38,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          'assets/figma/search.svg',
                          width: 16,
                          height: 16,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            onChanged: (value) {
                              setState(() {
                                _query = value;
                              });
                            },
                            style: const TextStyle(color: ink, fontSize: 11),
                            decoration: const InputDecoration(
                              hintText: 'Search veterinary care',
                              hintStyle: TextStyle(
                                color: Color(0xFF868397),
                                fontSize: 11,
                              ),
                              border: InputBorder.none,
                              isDense: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _FilterPill(label: 'Open now'),
                      const SizedBox(width: 6),
                      _FilterPill(label: 'Vet available'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${_providers.length} sample providers · nearest first',
                    style: const TextStyle(
                      color: Color(0xFF655F79),
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 8),
                  for (final provider in _providers) ...[
                    _ProviderCard(
                      provider: provider,
                      onDirections: () => _openDirections(provider),
                      onBookVisit: () => _openProvider(provider),
                    ),
                    const SizedBox(height: 8),
                  ],
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            bottom: 0,
            width: 292,
            height: 84,
            child: _VetsBottomNavigation(
              onHomeTap: () {
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              onHealthTap: () {
                Navigator.of(context).push<void>(
                  MaterialPageRoute<void>(builder: (_) => const HealthScreen()),
                );
              },
              onProfileTap: () {
                Navigator.of(context).push<void>(
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        const UserProfileScreen(initialFullName: 'User'),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _VetsHeading extends StatelessWidget {
  const _VetsHeading();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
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
                'Nearby care',
                style: TextStyle(
                  color: ink,
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Vet clinics & petshops with vet services',
          style: TextStyle(color: Color(0xFF655F79), fontSize: 11),
        ),
      ],
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: purple,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _ProviderCard extends StatelessWidget {
  const _ProviderCard({
    required this.provider,
    required this.onDirections,
    required this.onBookVisit,
  });

  final CareProviderData provider;
  final VoidCallback onDirections;
  final VoidCallback onBookVisit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            provider.name,
            style: const TextStyle(
              color: ink,
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '${provider.distance} · ★ ${provider.rating} · Demo provider',
            style: const TextStyle(color: Color(0xFF655F79), fontSize: 10),
          ),
          const SizedBox(height: 3),
          Text(
            provider.hours,
            style: const TextStyle(color: Color(0xFF237D68), fontSize: 10),
          ),
          const SizedBox(height: 3),
          const Text(
            '✓ Veterinary consultation',
            style: TextStyle(
              color: purple,
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _ProviderAction(
                  label: 'Directions',
                  background: const Color(0xFFF3E8FF),
                  foreground: purple,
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
    return SizedBox(
      height: 32,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800),
        ),
      ),
    );
  }
}

class _VetsBottomNavigation extends StatelessWidget {
  const _VetsBottomNavigation({
    required this.onHomeTap,
    required this.onHealthTap,
    required this.onProfileTap,
  });

  final VoidCallback onHomeTap;
  final VoidCallback onHealthTap;
  final VoidCallback onProfileTap;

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
            child: _VetsNavTab(
              icon: 'assets/figma/home_icon.svg',
              label: 'Home',
              onTap: onHomeTap,
            ),
          ),
          Positioned(
            left: 64,
            top: 7,
            width: 52,
            height: 60,
            child: _VetsNavTab(
              icon: 'assets/figma/heart_pulse.svg',
              label: 'Health',
              onTap: onHealthTap,
            ),
          ),
          Positioned(
            left: 120,
            top: 7,
            width: 52,
            height: 60,
            child: _VetsNavTab(
              icon: 'assets/figma/navbar_camera.svg',
              label: 'Scan',
              emphasized: true,
              onTap: () => showMessage(context, 'Scan belum tersedia.'),
            ),
          ),
          Positioned(
            left: 176,
            top: 7,
            width: 52,
            height: 60,
            child: const _ActiveVetsNavTab(),
          ),
          Positioned(
            left: 232,
            top: 7,
            width: 52,
            height: 60,
            child: _VetsProfileNavTab(onTap: onProfileTap),
          ),
        ],
      ),
    );
  }
}

class _VetsProfileNavTab extends StatelessWidget {
  const _VetsProfileNavTab({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        children: [
          SvgPicture.asset('assets/figma/ellipse.svg', width: 7, height: 7),
          const SizedBox(height: 6),
          SvgPicture.asset(
            'assets/figma/profile_shoulders.svg',
            width: 20,
            height: 9,
          ),
          const SizedBox(height: 10),
          const Text(
            'Profile',
            style: TextStyle(
              color: Color(0xFF756B86),
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _VetsNavTab extends StatelessWidget {
  const _VetsNavTab({
    required this.icon,
    required this.label,
    required this.onTap,
    this.emphasized = false,
  });

  final String icon;
  final String label;
  final VoidCallback onTap;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: emphasized
          ? Stack(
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
                      child: SvgPicture.asset(icon, width: 28, height: 28),
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  top: 42,
                  width: 52,
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Color(0xFF7429B2),
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            )
          : Column(
              children: [
                SvgPicture.asset(icon, width: 22, height: 22),
                const SizedBox(height: 10),
                Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF756B86),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
    );
  }
}

class _ActiveVetsNavTab extends StatelessWidget {
  const _ActiveVetsNavTab();

  @override
  Widget build(BuildContext context) {
    return Stack(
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
              color: Color(0xFF7429B2),
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }
}
