import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/app_constants.dart';
import '../models/history_session.dart';
import '../widgets/app_scaffold.dart';

class CreateSessionScreen extends StatefulWidget {
  const CreateSessionScreen({super.key});

  @override
  State<CreateSessionScreen> createState() => _CreateSessionScreenState();
}

class _CreateSessionScreenState extends State<CreateSessionScreen> {
  final _providerController = TextEditingController(text: 'Petshop Name');
  final _notesController = TextEditingController();
  String _petName = 'Arthur';
  String _sessionType = 'Grooming';
  DateTime _date = DateTime(2026, 8, 23);
  TimeOfDay _time = const TimeOfDay(hour: 14, minute: 15);
  int _rating = 4;

  @override
  void dispose() {
    _providerController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (selected != null && mounted) {
      setState(() {
        _date = selected;
      });
    }
  }

  Future<void> _pickTime() async {
    final selected = await showTimePicker(context: context, initialTime: _time);
    if (selected != null && mounted) {
      setState(() {
        _time = selected;
      });
    }
  }

  void _save() {
    Navigator.of(context).pop(
      HistorySessionData(
        petName: _petName,
        type: _sessionType,
        date:
            '${_date.day.toString().padLeft(2, '0')} '
            '${_monthName(_date.month)} ${_date.year}',
        time:
            '${_time.hour.toString().padLeft(2, '0')}:'
            '${_time.minute.toString().padLeft(2, '0')}',
        provider: _providerController.text.trim(),
        notes: _notesController.text.trim(),
        rating: _rating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                90 + MediaQuery.viewInsetsOf(context).bottom,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _CreateSessionHeading(),
                  const SizedBox(height: 16),
                  _DropdownField(
                    label: 'Pet',
                    value: _petName,
                    items: const ['Arthur'],
                    onChanged: (value) => setState(() => _petName = value),
                  ),
                  const SizedBox(height: 11),
                  _DropdownField(
                    label: 'Session type',
                    value: _sessionType,
                    items: const ['Grooming', 'Vet consultation', 'Check-up'],
                    onChanged: (value) => setState(() => _sessionType = value),
                  ),
                  const SizedBox(height: 11),
                  Row(
                    children: [
                      Expanded(
                        child: _PickerField(
                          label: 'Date',
                          value:
                              '${_date.day.toString().padLeft(2, '0')} '
                              '${_monthName(_date.month)} ${_date.year}',
                          onTap: _pickDate,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _PickerField(
                          label: 'Time',
                          value:
                              '${_time.hour.toString().padLeft(2, '0')}:'
                              '${_time.minute.toString().padLeft(2, '0')}',
                          onTap: _pickTime,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 11),
                  _TextField(
                    label: 'Petshop / provider',
                    controller: _providerController,
                  ),
                  const SizedBox(height: 11),
                  _TextField(
                    label: 'Notes · optional',
                    controller: _notesController,
                    hint: 'Add care details or visit notes…',
                    maxLines: 2,
                  ),
                  const SizedBox(height: 11),
                  _RatingField(
                    rating: _rating,
                    onChanged: (value) => setState(() => _rating = value),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 24,
            bottom: 24,
            width: 244,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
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
                      'Save Session',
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
        ],
      ),
    );
  }
}

String _monthName(int month) {
  const names = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  return names[month - 1];
}

class _CreateSessionHeading extends StatelessWidget {
  const _CreateSessionHeading();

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
                'Create session',
                style: TextStyle(
                  color: ink,
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        const Text(
          'Add a visit to your pet’s History Session.',
          style: TextStyle(color: Color(0xFF868397), fontSize: 11),
        ),
      ],
    );
  }
}

class _DropdownField extends StatelessWidget {
  const _DropdownField({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String label;
  final String value;
  final List<String> items;
  final ValueChanged<String> onChanged;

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
        const SizedBox(height: 5),
        Container(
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
              icon: SvgPicture.asset(
                'assets/figma/chevron_down.svg',
                width: 13,
                height: 13,
              ),
              style: const TextStyle(color: ink, fontSize: 12),
              items: items
                  .map(
                    (item) => DropdownMenuItem(value: item, child: Text(item)),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  onChanged(value);
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _PickerField extends StatelessWidget {
  const _PickerField({
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String value;
  final VoidCallback onTap;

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
        const SizedBox(height: 5),
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: 38,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(13),
            ),
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: const TextStyle(color: ink, fontSize: 12),
            ),
          ),
        ),
      ],
    );
  }
}

class _TextField extends StatelessWidget {
  const _TextField({
    required this.label,
    required this.controller,
    this.hint,
    this.maxLines = 1,
  });

  final String label;
  final TextEditingController controller;
  final String? hint;
  final int maxLines;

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
        const SizedBox(height: 5),
        Container(
          height: maxLines == 1 ? 38 : 55,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(13),
          ),
          alignment: Alignment.centerLeft,
          child: TextField(
            controller: controller,
            maxLines: maxLines,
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
      ],
    );
  }
}

class _RatingField extends StatelessWidget {
  const _RatingField({required this.rating, required this.onChanged});

  final int rating;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Rating · optional',
              style: TextStyle(
                color: Color(0xFF868397),
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              '$rating / 5',
              style: const TextStyle(
                color: purple,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 7),
        Container(
          height: 32,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(13),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(5, (index) {
              final filled = index < rating;
              return GestureDetector(
                onTap: () => onChanged(index + 1),
                child: SvgPicture.asset(
                  filled
                      ? 'assets/figma/star_filled.svg'
                      : 'assets/figma/star_empty.svg',
                  width: 17,
                  height: 17,
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
