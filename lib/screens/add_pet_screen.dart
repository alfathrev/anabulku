import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

import '../core/app_constants.dart';
import '../models/pet.dart';
import '../widgets/app_scaffold.dart';
import 'scan_pet_screen.dart';
import 'scan_review_screen.dart';

class AddPetScreen extends StatefulWidget {
  const AddPetScreen({super.key});

  @override
  State<AddPetScreen> createState() => _AddPetScreenState();
}

class _AddPetScreenState extends State<AddPetScreen> {
  final _nameController = TextEditingController();
  final _breedController = TextEditingController();
  final _weightController = TextEditingController();
  final _ageController = TextEditingController();

  String? _animalType;
  String? _sex;
  String? _photoPath;

  static const _animalTypes = ['Kucing', 'Anjing', 'Kelinci', 'Hamster'];
  static const _sexes = ['Male', 'Female'];

  @override
  void dispose() {
    _nameController.dispose();
    _breedController.dispose();
    _weightController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  Future<void> _openCamera() async {
    final photoPath = await Navigator.of(context).push<String>(
      MaterialPageRoute<String>(builder: (_) => const ScanPetScreen()),
    );

    if (photoPath == null || !mounted) {
      return;
    }

    final pet = await Navigator.of(context).push<PetData>(
      MaterialPageRoute<PetData>(
        builder: (_) => ScanReviewScreen(photoPath: photoPath),
      ),
    );

    if (pet != null && mounted) {
      Navigator.of(context).pop(pet);
    }
  }

  Future<void> _pickFromGallery() async {
    try {
      final photo = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (photo != null && mounted) {
        setState(() {
          _photoPath = photo.path;
        });
      }
    } catch (e) {
      if (mounted) {
        showMessage(context, 'Galeri gagal dibuka: $e');
      }
    }
  }

  void _save() {
    final name = _nameController.text.trim();
    final breed = _breedController.text.trim();
    final weight = _weightController.text.trim();
    final age = _ageController.text.trim();

    if (_photoPath == null ||
        name.isEmpty ||
        _animalType == null ||
        _sex == null ||
        breed.isEmpty ||
        weight.isEmpty ||
        age.isEmpty) {
      showMessage(context, 'Semua field wajib diisi.');
      return;
    }

    Navigator.of(context).pop(
      PetData(
        name: name,
        animalType: _animalType!,
        sex: _sex!,
        breed: breed,
        weight: weight,
        age: age,
        photoPath: _photoPath!,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ScreenScaffold(
      backgroundColor: const Color(0xFFEDF3FE),
      cornerRadius: 30,
      resizeToAvoidBottomInset: false,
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
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: SvgPicture.asset(
                    'assets/figma/arrow_left.svg',
                    width: 18,
                    height: 18,
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  'Add Pet',
                  style: TextStyle(
                    color: ink,
                    fontSize: 21,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              'All fields are required.',
              style: TextStyle(color: Color(0xFF868397), fontSize: 11),
            ),
            const SizedBox(height: 16),
            Container(
              height: 34,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: const Color(0xFFE7EAFB),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Text(
                        'Manual',
                        style: TextStyle(
                          color: purple,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: _openCamera,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              'assets/figma/scan_line.svg',
                              width: 14,
                              height: 14,
                            ),
                            const SizedBox(width: 5),
                            const Text(
                              'Scan Photo',
                              style: TextStyle(
                                color: purple,
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: _pickFromGallery,
              child: Container(
                height: 60,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: const BoxDecoration(
                        color: Color(0xFFE7EAFB),
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: const Icon(Icons.add, color: purple, size: 20),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _photoPath == null
                                ? 'Upload Photo *'
                                : 'Photo added',
                            style: const TextStyle(
                              color: purple,
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 3),
                          const Text(
                            'For your pet profile',
                            style: TextStyle(
                              color: Color(0xFF665D79),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (_photoPath != null)
                      const Icon(
                        Icons.check_circle,
                        color: Color(0xFF41CDBD),
                        size: 22,
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            _FormField(
              label: 'Pet name',
              child: _TextInput(
                controller: _nameController,
                hint: 'Enter pet name',
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _FormField(
                    label: 'Animal type',
                    child: _DropdownField(
                      value: _animalType,
                      hint: 'Select',
                      items: _animalTypes,
                      onChanged: (value) {
                        setState(() {
                          _animalType = value;
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _FormField(
                    label: 'Sex',
                    child: _DropdownField(
                      value: _sex,
                      hint: 'Select',
                      items: _sexes,
                      onChanged: (value) {
                        setState(() {
                          _sex = value;
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _FormField(
              label: 'Breed',
              child: _TextInput(
                controller: _breedController,
                hint: 'Enter breed',
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _FormField(
                    label: 'Weight',
                    child: _TextInput(
                      controller: _weightController,
                      hint: 'Enter',
                      suffix: 'kg',
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _FormField(
                    label: 'Age',
                    child: _TextInput(
                      controller: _ageController,
                      hint: 'Enter',
                      suffix: 'years',
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 42,
              child: ElevatedButton(
                onPressed: _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFBC76EF),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  'Save Pet',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FormField extends StatelessWidget {
  const _FormField({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        RichText(
          text: TextSpan(
            style: const TextStyle(
              color: Color(0xFF868397),
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
            children: [
              TextSpan(text: '$label '),
              const TextSpan(
                text: '*',
                style: TextStyle(color: purple),
              ),
            ],
          ),
        ),
        const SizedBox(height: 5),
        child,
      ],
    );
  }
}

class _TextInput extends StatelessWidget {
  const _TextInput({
    required this.controller,
    required this.hint,
    this.suffix,
    this.keyboardType,
  });

  final TextEditingController controller;
  final String hint;
  final String? suffix;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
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
            Text(
              suffix!,
              style: const TextStyle(color: Color(0xFF868397), fontSize: 11),
            ),
        ],
      ),
    );
  }
}

class _DropdownField extends StatelessWidget {
  const _DropdownField({
    required this.value,
    required this.hint,
    required this.items,
    required this.onChanged,
  });

  final String? value;
  final String hint;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          hint: Text(
            hint,
            style: const TextStyle(color: Color(0xFFAAA9B7), fontSize: 12),
          ),
          icon: SvgPicture.asset(
            'assets/figma/chevron_down.svg',
            width: 13,
            height: 13,
          ),
          items: items
              .map(
                (item) => DropdownMenuItem<String>(
                  value: item,
                  child: Text(item, style: const TextStyle(fontSize: 12)),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
