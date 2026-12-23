import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

import '../core/app_constants.dart';
import '../models/user_profile.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/profile_photo_sheet.dart';
import 'edit_profile_screen.dart';
import 'health_screen.dart';
import 'vets_screen.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key, required this.initialFullName});

  final String initialFullName;

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  late UserProfileData _profile;
  bool _showPhotoSheet = false;

  @override
  void initState() {
    super.initState();
    _profile = UserProfileData(
      fullName: widget.initialFullName,
      username: 'fathrev',
    );
  }

  Future<void> _openEditProfile() async {
    final updated = await Navigator.of(context).push<UserProfileData>(
      MaterialPageRoute<UserProfileData>(
        builder: (_) => EditProfileScreen(profile: _profile),
      ),
    );

    if (updated != null && mounted) {
      setState(() {
        _profile = updated;
      });
    }
  }

  void _closePhotoSheet() {
    setState(() {
      _showPhotoSheet = false;
    });
  }

  Future<void> _pickPhoto(ImageSource source) async {
    _closePhotoSheet();
    try {
      final photo = await ImagePicker().pickImage(source: source);
      if (photo != null && mounted) {
        setState(() {
          _profile = _profile.copyWith(photoPath: photo.path);
        });
      }
    } catch (error) {
      if (mounted) {
        showMessage(context, 'Foto gagal dibuka: $error');
      }
    }
  }

  void _removePhoto() {
    _closePhotoSheet();
    setState(() {
      _profile = _profile.copyWith(clearPhoto: true);
    });
  }

  void _openHealth() {
    Navigator.of(
      context,
    ).push<void>(MaterialPageRoute<void>(builder: (_) => const HealthScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final initial = _profile.fullName.trim().isEmpty
        ? 'F'
        : _profile.fullName.trim()[0].toUpperCase();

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
                  const _ProfileHeading(),
                  const SizedBox(height: 16),
                  _ProfileIdentity(
                    profile: _profile,
                    initial: initial,
                    onChangePhoto: () {
                      setState(() {
                        _showPhotoSheet = true;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  _ProfileDetailsSection(
                    title: 'Account details',
                    rows: [
                      _ProfileDetail(
                        icon: 'assets/figma/phone.svg',
                        label: 'Phone number',
                        value: _profile.phone,
                      ),
                      _ProfileDetail(
                        icon: 'assets/figma/mail.svg',
                        label: 'Email',
                        value: _profile.email,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _ProfileDetailsSection(
                    title: 'Personal details',
                    rows: [
                      _ProfileDetail(
                        icon: 'assets/figma/map_pin.svg',
                        label: 'Location',
                        value: _profile.location,
                      ),
                      _ProfileDetail(
                        icon: 'assets/figma/map.svg',
                        label: 'Place of birth',
                        value: _profile.placeOfBirth,
                      ),
                      _ProfileDetail(
                        icon: 'assets/figma/calendar_days_profile.svg',
                        label: 'Date of birth',
                        value: _profile.dateOfBirth,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 24,
            bottom: 108,
            width: 244,
            height: 42,
            child: ElevatedButton(
              onPressed: _openEditProfile,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFBC76EF),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                'Edit profile',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
              ),
            ),
          ),
          Positioned(
            left: 0,
            bottom: 0,
            width: 292,
            height: 84,
            child: _UserProfileBottomNavigation(
              onHomeTap: () => Navigator.of(context).maybePop(),
              onHealthTap: _openHealth,
            ),
          ),
          if (_showPhotoSheet) ...[
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _closePhotoSheet,
                child: const ColoredBox(color: Color(0x66242039)),
              ),
            ),
            Positioned(
              left: 0,
              bottom: 0,
              width: 292,
              height: 334,
              child: ProfilePhotoSheet(
                onTakePhoto: () => _pickPhoto(ImageSource.camera),
                onChooseGallery: () => _pickPhoto(ImageSource.gallery),
                onRemovePhoto: _removePhoto,
                onCancel: _closePhotoSheet,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ProfileHeading extends StatelessWidget {
  const _ProfileHeading();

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
                'My Profile',
                style: TextStyle(
                  color: ink,
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            SvgPicture.asset(
              'assets/figma/cat_branding.svg',
              width: 28,
              height: 24,
            ),
          ],
        ),
        const SizedBox(height: 10),
        const Text(
          'A little about the person behind the paws.',
          style: TextStyle(color: Color(0xFF868397), fontSize: 11),
        ),
      ],
    );
  }
}

class _ProfileIdentity extends StatelessWidget {
  const _ProfileIdentity({
    required this.profile,
    required this.initial,
    required this.onChangePhoto,
  });

  final UserProfileData profile;
  final String initial;
  final VoidCallback onChangePhoto;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 62,
            height: 62,
            clipBehavior: Clip.antiAlias,
            decoration: const BoxDecoration(
              color: Color(0xFFF3E8FF),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: profile.photoPath == null
                ? Text(
                    initial,
                    style: const TextStyle(
                      color: purple,
                      fontSize: 27,
                      fontWeight: FontWeight.w900,
                    ),
                  )
                : Image.file(
                    File(profile.photoPath!),
                    fit: BoxFit.cover,
                    width: 62,
                    height: 62,
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  profile.fullName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: ink,
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  '@${profile.username}',
                  style: const TextStyle(
                    color: Color(0xFF868397),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 5),
                GestureDetector(
                  onTap: onChangePhoto,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        'assets/figma/camera.svg',
                        width: 13,
                        height: 13,
                        colorFilter: const ColorFilter.mode(
                          purple,
                          BlendMode.srcIn,
                        ),
                      ),
                      const SizedBox(width: 5),
                      const Text(
                        'Change photo',
                        style: TextStyle(
                          color: purple,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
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

class _ProfileDetailsSection extends StatelessWidget {
  const _ProfileDetailsSection({required this.title, required this.rows});

  final String title;
  final List<_ProfileDetail> rows;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: ink,
            fontSize: 13,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            children: [
              for (var index = 0; index < rows.length; index++) ...[
                _ProfileDetailRow(detail: rows[index]),
                if (index < rows.length - 1)
                  const Divider(
                    height: 1,
                    thickness: 1,
                    color: Color(0xFFEEF0F7),
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _ProfileDetail {
  const _ProfileDetail({
    required this.icon,
    required this.label,
    required this.value,
  });

  final String icon;
  final String label;
  final String value;
}

class _ProfileDetailRow extends StatelessWidget {
  const _ProfileDetailRow({required this.detail});

  final _ProfileDetail detail;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: const Color(0xFFF3E8FF),
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(detail.icon, width: 14, height: 14),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  detail.label,
                  style: const TextStyle(
                    color: Color(0xFF868397),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  detail.value.isEmpty ? 'Not added' : detail.value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: ink, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _UserProfileBottomNavigation extends StatelessWidget {
  const _UserProfileBottomNavigation({
    required this.onHomeTap,
    required this.onHealthTap,
  });

  final VoidCallback onHomeTap;
  final VoidCallback onHealthTap;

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
            child: _ProfileNavTab(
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
            child: _ProfileNavTab(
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
            child: _ProfileNavTab(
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
            child: _ProfileNavTab(
              icon: 'assets/figma/map_pin1.svg',
              label: 'Vets',
              onTap: () {
                Navigator.of(context).push<void>(
                  MaterialPageRoute<void>(builder: (_) => const VetsScreen()),
                );
              },
            ),
          ),
          Positioned(
            left: 232,
            top: 7,
            width: 52,
            height: 60,
            child: const _ActiveProfileNavTab(),
          ),
        ],
      ),
    );
  }
}

class _ProfileNavTab extends StatelessWidget {
  const _ProfileNavTab({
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

class _ActiveProfileNavTab extends StatelessWidget {
  const _ActiveProfileNavTab();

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
