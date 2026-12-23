import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/app_constants.dart';
import '../models/history_session.dart';
import '../models/pet.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/chatbot_symbol.dart';
import 'add_pet_screen.dart';
import 'chatbot_screen.dart';
import 'create_session_screen.dart';
import 'health_screen.dart';
import 'pet_profile_screen.dart';
import 'profile_screen.dart';
import 'vets_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    this.userName = 'User',
    this.initialPets = const [],
  });

  final String userName;
  final List<PetData> initialPets;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<PetData> _pets = [];
  HistorySessionData? _createdSession;

  @override
  void initState() {
    super.initState();
    _pets.addAll(widget.initialPets);
  }

  Future<void> _openAddPet() async {
    final pet = await Navigator.of(context).push<PetData>(
      MaterialPageRoute<PetData>(builder: (_) => const AddPetScreen()),
    );

    if (pet != null && mounted) {
      setState(() {
        _pets.add(pet);
      });
    }
  }

  Future<void> _openPetProfile(PetData pet) async {
    final result = await Navigator.of(context).push<PetProfileResult>(
      MaterialPageRoute<PetProfileResult>(
        builder: (_) => PetProfileScreen(pet: pet),
      ),
    );

    if (result == null || !mounted) {
      return;
    }

    final index = _pets.indexOf(pet);
    if (index == -1) {
      return;
    }

    setState(() {
      if (result.deleted) {
        _pets.removeAt(index);
      } else if (result.pet != null) {
        _pets[index] = result.pet!;
      }
    });
  }

  Future<void> _openHealth() async {
    await Navigator.of(
      context,
    ).push<void>(MaterialPageRoute<void>(builder: (_) => const HealthScreen()));
  }

  Future<void> _openUserProfile() async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => UserProfileScreen(initialFullName: widget.userName),
      ),
    );
  }

  Future<void> _openVets() async {
    await Navigator.of(
      context,
    ).push<void>(MaterialPageRoute<void>(builder: (_) => const VetsScreen()));
  }

  Future<void> _openCreateSession() async {
    final session = await Navigator.of(context).push<HistorySessionData>(
      MaterialPageRoute<HistorySessionData>(
        builder: (_) => const CreateSessionScreen(),
      ),
    );

    if (session != null && mounted) {
      setState(() {
        _createdSession = session;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasPets = _pets.isNotEmpty;

    return ScreenScaffold(
      backgroundColor: const Color(0xFFEDF3FE),
      cornerRadius: 30,
      child: Stack(
        children: [
          Positioned.fill(
            bottom: 84,
            child: SingleChildScrollView(
              child: SizedBox(
                height: hasPets ? 632 : 720,
                child: Stack(
                  children: [
                    Positioned(
                      left: 24,
                      top: 40,
                      width: 198,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Welcome back',
                            style: TextStyle(
                              color: Color(0xFFAAA9B7),
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            widget.userName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: ink,
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      left: 226,
                      top: 38,
                      width: 44,
                      height: 48,
                      child: _ProfileAvatar(onTap: _openUserProfile),
                    ),
                    if (hasPets) ...[
                      Positioned(
                        left: 24,
                        top: 90,
                        width: 244,
                        height: 110,
                        child: _PetCarousel(
                          pets: _pets,
                          onAdd: _openAddPet,
                          onOpenPet: _openPetProfile,
                        ),
                      ),
                      const Positioned(
                        left: 24,
                        top: 214,
                        width: 244,
                        height: 110,
                        child: _PetHealthEntry(),
                      ),
                      const Positioned(
                        left: 24,
                        top: 338,
                        width: 244,
                        child: Text(
                          'Event',
                          style: TextStyle(
                            color: ink,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const Positioned(
                        left: 23,
                        top: 364,
                        width: 246,
                        height: 141,
                        child: _EventCard(),
                      ),
                      Positioned(
                        left: 24,
                        top: 516,
                        width: 244,
                        height: 20,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Expanded(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  'History Session',
                                  style: TextStyle(
                                    color: ink,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: _openCreateSession,
                              child: const Text(
                                'Create',
                                style: TextStyle(
                                  color: Color(0xFFBC76EF),
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        left: 24,
                        top: 553,
                        width: 244,
                        height: 55,
                        child: _createdSession == null
                            ? const _PetHistoryItem()
                            : _CreatedHistoryItem(session: _createdSession!),
                      ),
                    ] else ...[
                      Positioned(
                        left: 19,
                        top: 96,
                        width: 137,
                        height: 168,
                        child: _AddPetCard(onTap: _openAddPet),
                      ),
                      Positioned(
                        left: 168,
                        top: 93,
                        width: 137,
                        height: 168,
                        child: _AddPetCard(onTap: _openAddPet),
                      ),
                      const Positioned(
                        left: 23,
                        top: 300,
                        width: 246,
                        child: Text(
                          'Event',
                          style: TextStyle(
                            color: ink,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const Positioned(
                        left: 23,
                        top: 332,
                        width: 246,
                        height: 141,
                        child: _EventCard(),
                      ),
                      Positioned(
                        left: 23,
                        top: 496,
                        width: 246,
                        height: 20,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.centerLeft,
                                child: const Text(
                                  'History Session',
                                  style: TextStyle(
                                    color: ink,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: _openCreateSession,
                              child: const Text(
                                'Create',
                                style: TextStyle(
                                  color: Color(0xFFB68ACB),
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Positioned(
                        left: 23,
                        top: 524,
                        width: 40,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Today',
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
                      const Positioned(
                        left: 63,
                        top: 524,
                        width: 206,
                        height: 55,
                        child: _AppointmentCard(),
                      ),
                      const Positioned(
                        left: 23,
                        top: 594,
                        child: Text(
                          '17:00',
                          style: TextStyle(
                            color: ink,
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const Positioned(left: 76, top: 601, child: _Timeline()),
                    ],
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
            child: _HomeBottomNavigation(
              onHealthTap: _openHealth,
              onProfileTap: _openUserProfile,
              onVetsTap: _openVets,
            ),
          ),
          Positioned(
            right: 20,
            bottom: 96,
            width: 48,
            height: 48,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                Navigator.of(context).push<void>(
                  MaterialPageRoute<void>(
                    builder: (_) => const ChatbotScreen(),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E8FF),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 1.5),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x3B522182),
                      offset: Offset(0, 5),
                      blurRadius: 6,
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: const ChatbotSymbol(size: 26),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: ClipOval(
        child: const _IllustrationCrop(
          width: 44,
          height: 44,
          left: -409,
          top: -97,
        ),
      ),
    );
  }
}

class _IllustrationCrop extends StatelessWidget {
  const _IllustrationCrop({
    required this.width,
    required this.height,
    required this.left,
    required this.top,
  });

  final double width;
  final double height;
  final double left;
  final double top;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ClipRect(
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Positioned(
              left: left,
              top: top,
              width: 1000,
              height: 750,
              child: Image.asset(
                'assets/figma/home_illustration.png',
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddPetCard extends StatelessWidget {
  const _AddPetCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CustomPaint(
        foregroundPainter: const _DashedBorderPainter(),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: Color(0xFFBC76EF),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: SvgPicture.asset(
                  'assets/figma/plus.svg',
                  width: 22,
                  height: 22,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Add Pet',
                style: TextStyle(
                  color: ink,
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PetCarousel extends StatelessWidget {
  const _PetCarousel({
    required this.pets,
    required this.onAdd,
    required this.onOpenPet,
  });

  final List<PetData> pets;
  final VoidCallback onAdd;
  final ValueChanged<PetData> onOpenPet;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.zero,
      itemCount: pets.length + 1,
      separatorBuilder: (_, _) => const SizedBox(width: 10),
      itemBuilder: (context, index) {
        if (index == pets.length) {
          return SizedBox(width: 84, child: _CompactAddPetCard(onTap: onAdd));
        }

        final pet = pets[index];
        return SizedBox(
          width: 150,
          child: _SavedPetStripCard(pet: pet, onMore: () => onOpenPet(pet)),
        );
      },
    );
  }
}

class _SavedPetStripCard extends StatelessWidget {
  const _SavedPetStripCard({required this.pet, required this.onMore});

  final PetData pet;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(13),
            child: Image.file(
              File(pet.photoPath),
              width: 48,
              height: 48,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                width: 48,
                height: 48,
                color: const Color(0xFF41CDBD),
                alignment: Alignment.center,
                child: const Icon(Icons.pets, color: Colors.white, size: 26),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  pet.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: ink,
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${pet.age} Years old',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Color(0xFF868397), fontSize: 9),
                ),
                const SizedBox(height: 4),
                SizedBox(
                  height: 32,
                  child: ElevatedButton(
                    onPressed: onMore,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFBC76EF),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      'More',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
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

class _CompactAddPetCard extends StatelessWidget {
  const _CompactAddPetCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CustomPaint(
        foregroundPainter: const _DashedBorderPainter(),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
          ),
          alignment: Alignment.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset('assets/figma/plus.svg', width: 28, height: 28),
              const SizedBox(height: 8),
              const Text(
                'Add Pet',
                style: TextStyle(
                  color: ink,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PetHealthEntry extends StatelessWidget {
  const _PetHealthEntry();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: const Color(0xFFF3E8FF),
        borderRadius: BorderRadius.circular(18),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.topLeft,
        child: SizedBox(
          width: 218,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  SvgPicture.asset(
                    'assets/figma/heart_pulse.svg',
                    width: 23,
                    height: 23,
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Pet feeling unwell?',
                      style: TextStyle(
                        color: ink,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 7),
              const Text(
                'A little care starts here.',
                style: TextStyle(
                  color: Color(0xFF655F79),
                  fontSize: 11,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 7),
              GestureDetector(
                onTap: () {
                  showMessage(context, 'Pet health belum tersedia.');
                },
                child: Container(
                  height: 32,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFFBC76EF),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Text(
                    'Explore Pet Health',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800),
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

class _PetHistoryItem extends StatelessWidget {
  const _PetHistoryItem();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: 32,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '23 Aug',
                  style: TextStyle(
                    color: Color(0xFF868397),
                    fontSize: 8,
                    height: 1.35,
                  ),
                ),
                Text(
                  '14:15',
                  style: TextStyle(
                    color: ink,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(17),
            ),
            child: Row(
              children: [
                SvgPicture.asset(
                  'assets/figma/heart_pulse.svg',
                  width: 20,
                  height: 20,
                ),
                const SizedBox(width: 7),
                const Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: SizedBox(
                      width: 107,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Petshop Name',
                            style: TextStyle(
                              color: ink,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              height: 1.35,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Grooming session',
                            style: TextStyle(
                              color: Color(0xFF868397),
                              fontSize: 9,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const Text(
                  '4.5',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CreatedHistoryItem extends StatelessWidget {
  const _CreatedHistoryItem({required this.session});

  final HistorySessionData session;

  @override
  Widget build(BuildContext context) {
    final dateParts = session.date.split(' ');
    final shortDate = dateParts.length >= 2
        ? '${dateParts[0]} ${dateParts[1]}'
        : session.date;

    return Row(
      children: [
        SizedBox(
          width: 32,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                shortDate,
                style: const TextStyle(
                  color: Color(0xFF868397),
                  fontSize: 8,
                  height: 1.35,
                ),
              ),
              Text(
                session.time,
                style: const TextStyle(
                  color: ink,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(17),
            ),
            child: Row(
              children: [
                SvgPicture.asset(
                  'assets/figma/heart_pulse.svg',
                  width: 20,
                  height: 20,
                ),
                const SizedBox(width: 7),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        session.provider,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: ink,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${session.type} session',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF868397),
                          fontSize: 9,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  session.rating.toString(),
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  const _DashedBorderPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFBC76EF)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(1, 1, size.width - 2, size.height - 2),
          const Radius.circular(18),
        ),
      );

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

class _EventCard extends StatelessWidget {
  const _EventCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 86,
            child: const _IllustrationCrop(
              width: 246,
              height: 86,
              left: -206,
              top: -391,
            ),
          ),
          SizedBox(
            height: 55,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Grooming',
                        style: TextStyle(
                          color: ink,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Today 20:15',
                        style: TextStyle(color: Color(0xFFAAA9B7), fontSize: 9),
                      ),
                    ],
                  ),
                  Container(
                    width: 72,
                    height: 32,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFFBC76EF),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Text(
                      'Route',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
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

class _AppointmentCard extends StatelessWidget {
  const _AppointmentCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: const _IllustrationCrop(
              width: 40,
              height: 40,
              left: -253,
              top: -591,
            ),
          ),
          const SizedBox(width: 8),
          const Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Petshop Name',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Color(0xFF111111),
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'DR. OJQJQS)JS',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Color(0xFFAAA9B7), fontSize: 9),
                ),
              ],
            ),
          ),
          const Text(
            '4.5',
            style: TextStyle(
              color: Color(0xFF111111),
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _Timeline extends StatelessWidget {
  const _Timeline();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        19,
        (index) => Padding(
          padding: EdgeInsets.only(right: index == 18 ? 0 : 6),
          child: Container(width: 4, height: 1, color: const Color(0xFFCDD3DF)),
        ),
      ),
    );
  }
}

class _HomeBottomNavigation extends StatelessWidget {
  const _HomeBottomNavigation({
    required this.onHealthTap,
    required this.onProfileTap,
    required this.onVetsTap,
  });

  final VoidCallback onHealthTap;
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
            child: Column(
              children: [
                Container(
                  width: 42,
                  height: 31,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3E8FF),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  alignment: Alignment.topCenter,
                  padding: const EdgeInsets.only(top: 5),
                  child: SvgPicture.asset(
                    'assets/figma/home_icon.svg',
                    width: 20,
                    height: 19,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Home',
                  style: TextStyle(
                    color: Color(0xFF7429B2),
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 64,
            top: 7,
            width: 52,
            height: 60,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onHealthTap,
              child: Column(
                children: [
                  SvgPicture.asset(
                    'assets/figma/heart_pulse.svg',
                    width: 22,
                    height: 22,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Health',
                    style: TextStyle(
                      color: Color(0xFF756B86),
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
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
                      fontWeight: FontWeight.w800,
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
              child: Column(
                children: [
                  SvgPicture.asset(
                    'assets/figma/map_pin.svg',
                    width: 22,
                    height: 22,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Vets',
                    style: TextStyle(
                      color: Color(0xFF756B86),
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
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
              child: Column(
                children: [
                  SvgPicture.asset(
                    'assets/figma/ellipse.svg',
                    width: 7,
                    height: 7,
                  ),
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
                      fontWeight: FontWeight.w800,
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
