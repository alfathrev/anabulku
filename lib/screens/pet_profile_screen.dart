import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/app_constants.dart';
import '../models/pet.dart';
import '../widgets/app_scaffold.dart';
import 'edit_pet_screen.dart';
import 'profile_screen.dart';
import 'take_pet_photo_screen.dart';
import 'vets_screen.dart';

class PetProfileResult {
  const PetProfileResult.updated(this.pet) : deleted = false;

  const PetProfileResult.deleted() : pet = null, deleted = true;

  final PetData? pet;
  final bool deleted;
}

class PetProfileScreen extends StatefulWidget {
  const PetProfileScreen({super.key, required this.pet});

  final PetData pet;

  @override
  State<PetProfileScreen> createState() => _PetProfileScreenState();
}

class _PetProfileScreenState extends State<PetProfileScreen> {
  late PetData _pet;
  bool _menuOpen = false;
  bool _deleteOpen = false;

  @override
  void initState() {
    super.initState();
    _pet = widget.pet;
  }

  Future<void> _edit() async {
    setState(() => _menuOpen = false);
    final updated = await Navigator.of(context).push<PetData>(
      MaterialPageRoute<PetData>(builder: (_) => EditPetScreen(pet: _pet)),
    );

    if (updated != null && mounted) {
      setState(() => _pet = updated);
    }
  }

  Future<void> _takePhoto() async {
    final photoPath = await Navigator.of(context).push<String>(
      MaterialPageRoute<String>(
        builder: (_) => TakePetPhotoScreen(petName: _pet.name),
      ),
    );

    if (photoPath != null && mounted) {
      setState(() {
        _pet = _pet.copyWith(photoPath: photoPath);
      });
    }
  }

  void _close() {
    Navigator.of(context).pop(PetProfileResult.updated(_pet));
  }

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      backgroundColor: const Color(0xFFEDF3FE),
      cornerRadius: 30,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Positioned.fill(
            bottom: 84,
            child: SingleChildScrollView(
              child: SizedBox(
                height: 632,
                child: Stack(
                  clipBehavior: Clip.hardEdge,
                  children: [
                    Positioned(
                      left: 0,
                      top: 0,
                      width: 292,
                      height: 251,
                      child: Container(
                        color: const Color(0xFF41CDBD),
                        child: Stack(
                          clipBehavior: Clip.hardEdge,
                          children: [
                            Positioned.fill(
                              child: Image.file(
                                File(_pet.photoPath),
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) => const ColoredBox(
                                  color: Color(0xFF41CDBD),
                                  child: Center(
                                    child: Icon(
                                      Icons.pets,
                                      color: Colors.white,
                                      size: 72,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              left: 13,
                              top: 39,
                              width: 24,
                              height: 20,
                              child: GestureDetector(
                                onTap: _close,
                                child: SvgPicture.asset(
                                  'assets/figma/arrow_left.svg',
                                  width: 24,
                                  height: 20,
                                ),
                              ),
                            ),
                            Positioned(
                              left: 257,
                              top: 39,
                              width: 20,
                              height: 20,
                              child: GestureDetector(
                                onTap: () =>
                                    setState(() => _menuOpen = !_menuOpen),
                                child: const Icon(
                                  Icons.more_horiz,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      top: 233,
                      width: 292,
                      height: 160,
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(18),
                            topRight: Radius.circular(18),
                            bottomLeft: Radius.circular(29),
                            bottomRight: Radius.circular(29),
                          ),
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              left: 19,
                              top: 22,
                              width: 150,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _pet.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: ink,
                                      fontSize: 19,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    '${_pet.age} Years old',
                                    style: const TextStyle(
                                      color: Color(0xFFAAA9B7),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Positioned(
                              left: 177,
                              top: 22,
                              width: 100,
                              height: 34,
                              child: GestureDetector(
                                onTap: _takePhoto,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFBC76EF),
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  alignment: Alignment.center,
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        SvgPicture.asset(
                                          'assets/figma/camera.svg',
                                          width: 16,
                                          height: 16,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          'Take A Photo',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              left: 9,
                              top: 79,
                              width: 274,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  _Attribute(label: 'Sex', value: _pet.sex),
                                  _Attribute(label: 'Breed', value: _pet.breed),
                                  _Attribute(
                                    label: 'Weight',
                                    value: '${_pet.weight} kg',
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      top: 393,
                      width: 292,
                      height: 239,
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Color(0xFFE7EAFB),
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(32),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 15,
                      top: 416,
                      width: 262,
                      child: Row(
                        children: [
                          Expanded(
                            child: _HealthMetric(
                              label: 'Meal Session',
                              value: '3/Hours',
                              icon: Icons.restaurant,
                              gradient: const [
                                Color(0xFFC983FA),
                                Color(0xFFBC77F1),
                              ],
                              chart: const CustomPaint(
                                painter: _MealChartPainter(),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _HealthMetric(
                              label: 'Health Session',
                              value: '2/Week',
                              icon: Icons.favorite,
                              gradient: const [
                                Color(0xFF6020B7),
                                Color(0xFF5C27B6),
                              ],
                              chart: const CustomPaint(
                                painter: _HealthBarChartPainter(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      left: 19,
                      top: 525,
                      width: 254,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'History Session',
                              style: TextStyle(
                                color: ink,
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(width: 94),
                            Text(
                              'Create',
                              style: TextStyle(
                                color: Color(0xFFB68ACB),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 19,
                      top: 553,
                      width: 40,
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '23 Aug',
                            style: TextStyle(
                              color: Color(0xFFAAA9B7),
                              fontSize: 8,
                            ),
                          ),
                          Text(
                            '14:15',
                            style: TextStyle(
                              color: ink,
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      left: 59,
                      top: 553,
                      width: 218,
                      height: 55,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(17),
                        ),
                        child: const Row(
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundColor: Color(0xFF41CDBD),
                              child: Icon(Icons.pets, color: Colors.white),
                            ),
                            SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Petshop Name',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: Color(0xFF111111),
                                      fontSize: 11,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  Text(
                                    'DR. OJQJQS)JS',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: Color(0xFFAAA9B7),
                                      fontSize: 8,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              '4.5',
                              style: TextStyle(
                                color: Color(0xFF111111),
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (_menuOpen)
            Positioned(
              left: 132,
              top: 67,
              width: 143,
              child: _PetOptionsMenu(
                onEdit: _edit,
                onDelete: () => setState(() {
                  _menuOpen = false;
                  _deleteOpen = true;
                }),
              ),
            ),
          if (_deleteOpen) ...[
            Positioned.fill(
              child: GestureDetector(
                onTap: () => setState(() => _deleteOpen = false),
                child: const ColoredBox(color: Color(0x66242039)),
              ),
            ),
            Positioned(
              left: 0,
              top: 298,
              width: 292,
              height: 334,
              child: _DeleteConfirmation(
                pet: _pet,
                onCancel: () => setState(() => _deleteOpen = false),
                onDelete: () {
                  Navigator.of(context).pop(const PetProfileResult.deleted());
                },
              ),
            ),
          ],
          Positioned(
            left: 0,
            bottom: 0,
            width: 292,
            height: 84,
            child: _PetProfileBottomNavigation(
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

class _Attribute extends StatelessWidget {
  const _Attribute({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 54,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: const BoxDecoration(
              color: Color(0xFFF3E8FF),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Icon(
              label == 'Sex'
                  ? Icons.male
                  : label == 'Breed'
                  ? Icons.pets
                  : Icons.monitor_weight_outlined,
              color: purple,
              size: 18,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: const TextStyle(color: Color(0xFFAAA9B7), fontSize: 10),
          ),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: ink,
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _HealthMetric extends StatelessWidget {
  const _HealthMetric({
    required this.label,
    required this.value,
    required this.icon,
    required this.gradient,
    required this.chart,
  });

  final String label;
  final String value;
  final IconData icon;
  final List<Color> gradient;
  final Widget chart;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: gradient),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x387234BB),
            offset: Offset(0, 14),
            blurRadius: 22,
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Positioned(
            left: 0,
            top: 3,
            width: 25,
            height: 25,
            child: Icon(icon, color: Colors.white, size: 25),
          ),
          Positioned(
            left: 36,
            top: 1,
            width: 81,
            child: Text(
              label,
              style: const TextStyle(color: Color(0xABFFFFFF), fontSize: 7),
            ),
          ),
          Positioned(
            left: 36,
            top: 13,
            width: 81,
            child: Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Positioned(left: 3, top: 43, width: 101, height: 27, child: chart),
        ],
      ),
    );
  }
}

class _MealChartPainter extends CustomPainter {
  const _MealChartPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.85)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final path = Path()
      ..moveTo(0, size.height * 0.72)
      ..cubicTo(
        size.width * 0.13,
        size.height * 0.05,
        size.width * 0.24,
        size.height * 0.05,
        size.width * 0.36,
        size.height * 0.72,
      )
      ..cubicTo(
        size.width * 0.48,
        size.height * 1.04,
        size.width * 0.58,
        size.height * 1.04,
        size.width * 0.68,
        size.height * 0.72,
      )
      ..cubicTo(
        size.width * 0.78,
        size.height * 0.38,
        size.width * 0.88,
        size.height * 0.38,
        size.width,
        size.height * 0.72,
      );
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _HealthBarChartPainter extends CustomPainter {
  const _HealthBarChartPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const heights = [
      12.0,
      20.0,
      25.0,
      17.0,
      20.0,
      23.0,
      22.0,
      21.0,
      13.0,
      12.0,
      11.0,
      26.0,
      24.0,
      22.0,
      19.0,
    ];
    final paint = Paint()..style = PaintingStyle.fill;

    for (var index = 0; index < heights.length; index++) {
      paint.color = index < 11
          ? const Color(0xFF9251D1)
          : const Color(0xFFD5B9FA);
      final left = index * 7.0;
      canvas.drawRect(
        Rect.fromLTWH(left, size.height - heights[index], 3, heights[index]),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PetProfileBottomNavigation extends StatelessWidget {
  const _PetProfileBottomNavigation({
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
            child: _NavigationTab(
              icon: 'assets/figma/home_icon.svg',
              label: 'Home',
              active: true,
            ),
          ),
          Positioned(
            left: 64,
            top: 7,
            width: 52,
            height: 60,
            child: _NavigationTab(
              icon: 'assets/figma/heart_pulse.svg',
              label: 'Health',
            ),
          ),
          Positioned(
            left: 120,
            top: 7,
            width: 52,
            height: 60,
            child: _NavigationTab(
              icon: 'assets/figma/navbar_camera.svg',
              label: 'Scan',
              emphasized: true,
            ),
          ),
          Positioned(
            left: 176,
            top: 7,
            width: 52,
            height: 60,
            child: _NavigationTab(
              icon: 'assets/figma/map_pin.svg',
              label: 'Vets',
              onTap: onVetsTap,
            ),
          ),
          Positioned(
            left: 232,
            top: 7,
            width: 52,
            height: 60,
            child: _ProfileNavigationTab(onTap: onProfileTap),
          ),
        ],
      ),
    );
  }
}

class _NavigationTab extends StatelessWidget {
  const _NavigationTab({
    required this.icon,
    required this.label,
    this.active = false,
    this.emphasized = false,
    this.onTap,
  });

  final String icon;
  final String label;
  final bool active;
  final bool emphasized;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tab = emphasized
        ? Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: -4,
                top: -27,
                width: 60,
                height: 60,
                child: Container(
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
              Container(
                width: active ? 42 : 22,
                height: active ? 31 : 22,
                decoration: active
                    ? BoxDecoration(
                        color: const Color(0xFFF3E8FF),
                        borderRadius: BorderRadius.circular(13),
                      )
                    : null,
                alignment: Alignment.center,
                child: SvgPicture.asset(icon, width: 20, height: 19),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: TextStyle(
                  color: active
                      ? const Color(0xFF7429B2)
                      : const Color(0xFF756B86),
                  fontSize: 10,
                  fontWeight: active ? FontWeight.w800 : FontWeight.w700,
                ),
              ),
            ],
          );

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: tab,
    );
  }
}

class _ProfileNavigationTab extends StatelessWidget {
  const _ProfileNavigationTab({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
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
          Positioned(
            left: 0,
            top: 37,
            width: 52,
            child: const Text(
              'Profile',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF756B86),
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PetOptionsMenu extends StatelessWidget {
  const _PetOptionsMenu({required this.onEdit, required this.onDelete});

  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Color(0x2935234F),
            offset: Offset(0, 8),
            blurRadius: 20,
          ),
        ],
      ),
      child: Column(
        children: [
          _MenuAction(
            asset: 'assets/figma/pencil.svg',
            label: 'Edit Pet',
            color: ink,
            onTap: onEdit,
          ),
          const Divider(height: 1, color: Color(0xFFE7EAFB)),
          _MenuAction(
            asset: 'assets/figma/trash.svg',
            label: 'Delete Pet',
            color: const Color(0xFFC94C69),
            onTap: onDelete,
          ),
        ],
      ),
    );
  }
}

class _MenuAction extends StatelessWidget {
  const _MenuAction({
    required this.asset,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final String asset;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: 38,
        child: Row(
          children: [
            SvgPicture.asset(asset, width: 16, height: 16),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: color,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DeleteConfirmation extends StatelessWidget {
  const _DeleteConfirmation({
    required this.pet,
    required this.onCancel,
    required this.onDelete,
  });

  final PetData pet;
  final VoidCallback onCancel;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 10, 24, 20),
      decoration: const BoxDecoration(
        color: Color(0xFFEDF3FE),
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      child: Column(
        children: [
          Container(
            width: 32,
            height: 4,
            decoration: BoxDecoration(
              color: const Color(0xFFCFCBDD),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(13),
                child: Image.file(
                  File(pet.photoPath),
                  width: 58,
                  height: 58,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    width: 58,
                    height: 58,
                    color: const Color(0xFF41CDBD),
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.pets,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pet.name,
                      style: const TextStyle(
                        color: ink,
                        fontSize: 19,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${pet.breed} · ${pet.sex} · ${pet.age} years',
                      style: const TextStyle(
                        color: Color(0xFF868397),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Delete Pet?',
              style: const TextStyle(
                color: ink,
                fontSize: 21,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            '${pet.name}’s pet profile will be removed from your pets. This action can’t be undone.',
            style: const TextStyle(
              color: Color(0xFF868397),
              fontSize: 12,
              height: 1.45,
            ),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            height: 42,
            child: ElevatedButton(
              onPressed: onCancel,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF3E8FF),
                foregroundColor: purple,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                'Cancel',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
              ),
            ),
          ),
          const SizedBox(height: 7),
          SizedBox(
            width: double.infinity,
            height: 42,
            child: ElevatedButton(
              onPressed: onDelete,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFC94C69),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                'Delete Pet',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
