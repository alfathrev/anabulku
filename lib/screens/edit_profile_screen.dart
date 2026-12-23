import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

import '../core/app_constants.dart';
import '../models/user_profile.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/profile_photo_sheet.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key, required this.profile});

  final UserProfileData profile;

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController _fullNameController;
  late final TextEditingController _usernameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _emailController;
  late final TextEditingController _locationController;
  late final TextEditingController _placeOfBirthController;
  late final TextEditingController _dateOfBirthController;
  late String? _photoPath;
  bool _showPhotoSheet = false;

  @override
  void initState() {
    super.initState();
    _fullNameController = TextEditingController(text: widget.profile.fullName);
    _usernameController = TextEditingController(text: widget.profile.username);
    _phoneController = TextEditingController(text: widget.profile.phone);
    _emailController = TextEditingController(text: widget.profile.email);
    _locationController = TextEditingController(text: widget.profile.location);
    _placeOfBirthController = TextEditingController(
      text: widget.profile.placeOfBirth,
    );
    _dateOfBirthController = TextEditingController(
      text: widget.profile.dateOfBirth,
    );
    _photoPath = widget.profile.photoPath;
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _usernameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _locationController.dispose();
    _placeOfBirthController.dispose();
    _dateOfBirthController.dispose();
    super.dispose();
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
          _photoPath = photo.path;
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
      _photoPath = null;
    });
  }

  Future<void> _pickDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (selected != null && mounted) {
      setState(() {
        _dateOfBirthController.text =
            '${selected.day.toString().padLeft(2, '0')}/'
            '${selected.month.toString().padLeft(2, '0')}/'
            '${(selected.year % 100).toString().padLeft(2, '0')}';
      });
    }
  }

  void _save() {
    Navigator.of(context).pop(
      widget.profile.copyWith(
        fullName: _fullNameController.text.trim(),
        username: _usernameController.text.trim().replaceFirst('@', ''),
        phone: _phoneController.text.trim(),
        email: _emailController.text.trim(),
        location: _locationController.text.trim(),
        placeOfBirth: _placeOfBirthController.text.trim(),
        dateOfBirth: _dateOfBirthController.text.trim(),
        photoPath: _photoPath,
        clearPhoto: _photoPath == null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final initial = _fullNameController.text.trim().isEmpty
        ? 'F'
        : _fullNameController.text.trim()[0].toUpperCase();

    return ScreenScaffold(
      backgroundColor: const Color(0xFFEDF3FE),
      cornerRadius: 30,
      resizeToAvoidBottomInset: false,
      child: Stack(
        children: [
          Positioned.fill(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                24,
                32,
                24,
                24 + MediaQuery.viewInsetsOf(context).bottom,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _EditProfileHeading(),
                  const SizedBox(height: 12),
                  _EditProfileIdentity(
                    username: _usernameController.text,
                    initial: initial,
                    photoPath: _photoPath,
                    onChangePhoto: () {
                      setState(() {
                        _showPhotoSheet = true;
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                  _ProfileField(
                    label: 'Full name',
                    hint: 'Enter full name',
                    controller: _fullNameController,
                  ),
                  const SizedBox(height: 8),
                  _ProfileField(
                    label: 'Username',
                    hint: 'Enter username',
                    controller: _usernameController,
                  ),
                  const SizedBox(height: 8),
                  _ProfileField(
                    label: 'Phone number',
                    hint: 'Enter phone number',
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 8),
                  _ProfileField(
                    label: 'Email',
                    hint: 'Enter email address',
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 8),
                  _ProfileField(
                    label: 'Location',
                    hint: 'City, country',
                    controller: _locationController,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _ProfileField(
                          label: 'Place of birth',
                          hint: 'Enter city',
                          controller: _placeOfBirthController,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _ProfileField(
                          label: 'Date of birth',
                          hint: 'DD/MM/YY',
                          controller: _dateOfBirthController,
                          readOnly: true,
                          onTap: _pickDate,
                          suffix: 'assets/figma/calendar_days.svg',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    height: 42,
                    child: ElevatedButton(
                      onPressed: _save,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFBC76EF),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        'Save changes',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        color: purple,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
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

class _EditProfileHeading extends StatelessWidget {
  const _EditProfileHeading();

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
                'Edit Profile',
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
          'Keep your personal details up to date.',
          style: TextStyle(color: Color(0xFF868397), fontSize: 11),
        ),
      ],
    );
  }
}

class _EditProfileIdentity extends StatelessWidget {
  const _EditProfileIdentity({
    required this.username,
    required this.initial,
    required this.photoPath,
    required this.onChangePhoto,
  });

  final String username;
  final String initial;
  final String? photoPath;
  final VoidCallback onChangePhoto;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            clipBehavior: Clip.antiAlias,
            decoration: const BoxDecoration(
              color: Color(0xFFF3E8FF),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: photoPath == null
                ? Text(
                    initial,
                    style: const TextStyle(
                      color: purple,
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                    ),
                  )
                : Image.file(
                    File(photoPath!),
                    fit: BoxFit.cover,
                    width: 46,
                    height: 46,
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '@${username.replaceFirst('@', '')}',
                  style: const TextStyle(
                    color: ink,
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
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

class _ProfileField extends StatelessWidget {
  const _ProfileField({
    required this.label,
    required this.hint,
    required this.controller,
    this.keyboardType,
    this.readOnly = false,
    this.onTap,
    this.suffix,
  });

  final String label;
  final String hint;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final bool readOnly;
  final VoidCallback? onTap;
  final String? suffix;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF868397),
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          height: 34,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(13),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: keyboardType,
                  readOnly: readOnly,
                  onTap: onTap,
                  style: const TextStyle(color: ink, fontSize: 12),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: const TextStyle(
                      color: Color(0xFFAAA9B7),
                      fontSize: 12,
                    ),
                    border: InputBorder.none,
                    isDense: true,
                  ),
                ),
              ),
              if (suffix != null)
                SvgPicture.asset(suffix!, width: 13, height: 13),
            ],
          ),
        ),
      ],
    );
  }
}
