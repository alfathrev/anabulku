import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

import '../core/app_constants.dart';
import '../widgets/app_scaffold.dart';

class ScanPetScreen extends StatefulWidget {
  const ScanPetScreen({super.key});

  @override
  State<ScanPetScreen> createState() => _ScanPetScreenState();
}

class _ScanPetScreenState extends State<ScanPetScreen> {
  CameraController? _controller;
  String? _error;
  bool _capturing = false;
  bool _flashOn = false;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        setState(() {
          _error = 'Kamera tidak tersedia.';
        });
        return;
      }

      final controller = CameraController(
        cameras.first,
        ResolutionPreset.medium,
        enableAudio: false,
      );
      await controller.initialize();

      if (!mounted) {
        await controller.dispose();
        return;
      }

      setState(() {
        _controller = controller;
      });
    } on CameraException catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Kamera gagal dibuka: ${e.description ?? e.code}';
        });
      }
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _capture() async {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized || _capturing) {
      return;
    }

    setState(() {
      _capturing = true;
    });

    try {
      final file = await controller.takePicture();
      if (mounted) {
        Navigator.of(context).pop(file.path);
      }
    } on CameraException catch (e) {
      if (mounted) {
        showMessage(
          context,
          'Gagal mengambil foto: ${e.description ?? e.code}',
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _capturing = false;
        });
      }
    }
  }

  Future<void> _pickFromGallery() async {
    try {
      final file = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (file != null && mounted) {
        Navigator.of(context).pop(file.path);
      }
    } catch (e) {
      if (mounted) {
        showMessage(context, 'Galeri gagal dibuka: $e');
      }
    }
  }

  Future<void> _toggleFlash() async {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) {
      return;
    }

    final next = !_flashOn;
    try {
      await controller.setFlashMode(next ? FlashMode.torch : FlashMode.off);
      setState(() {
        _flashOn = next;
      });
    } on CameraException catch (e) {
      if (mounted) {
        showMessage(context, 'Flash gagal diubah: ${e.description ?? e.code}');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;

    return ScreenScaffold(
      backgroundColor: const Color(0xFFEDF3FE),
      cornerRadius: 30,
      child: Stack(
        children: [
          Positioned(
            left: 24,
            top: 34,
            width: 244,
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: SvgPicture.asset(
                    'assets/figma/x.svg',
                    width: 18,
                    height: 18,
                  ),
                ),
                const SizedBox(width: 15),
                const Expanded(
                  child: Text(
                    'Scan Pet',
                    style: TextStyle(
                      color: ink,
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                SvgPicture.asset(
                  'assets/figma/scan_line.svg',
                  width: 18,
                  height: 18,
                ),
              ],
            ),
          ),
          Positioned(
            left: 16,
            top: 87,
            width: 260,
            height: 337,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    color: const Color(0xFF41CDBD),
                    child: controller != null && controller.value.isInitialized
                        ? CameraPreview(controller)
                        : Center(
                            child: _error == null
                                ? const CircularProgressIndicator(color: purple)
                                : Padding(
                                    padding: const EdgeInsets.all(24),
                                    child: Text(
                                      _error!,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        color: ink,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                          ),
                  ),
                  const IgnorePointer(
                    child: CustomPaint(painter: _CameraGridPainter()),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 84,
            top: 105,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.87),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  SvgPicture.asset(
                    'assets/figma/sparkles.svg',
                    width: 12,
                    height: 12,
                  ),
                  const SizedBox(width: 5),
                  const Text(
                    'Photo scan',
                    style: TextStyle(
                      color: purple,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 24,
            top: 440,
            width: 244,
            child: const Column(
              children: [
                Text(
                  'Keep your pet inside the guide',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: ink,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Use good light. Capture the face and body\nto suggest an animal type and breed.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF868397),
                    fontSize: 11,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 35,
            top: 521,
            width: 222,
            height: 68,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: _pickFromGallery,
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.photo_library_outlined,
                        color: purple,
                        size: 23,
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Gallery',
                        style: TextStyle(color: purple, fontSize: 9),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: _capturing ? null : _capture,
                  child: SvgPicture.asset(
                    'assets/figma/scan_shutter.svg',
                    width: 64,
                    height: 64,
                  ),
                ),
                GestureDetector(
                  onTap: _toggleFlash,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _flashOn ? Icons.flash_on : Icons.flash_off,
                        color: purple,
                        size: 23,
                      ),
                      const SizedBox(height: 5),
                      Text(
                        _flashOn ? 'Flash on' : 'Flash off',
                        style: const TextStyle(color: purple, fontSize: 9),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 24,
            top: 605,
            width: 244,
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: const Text(
                'Enter details manually instead',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: purple,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CameraGridPainter extends CustomPainter {
  const _CameraGridPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.55)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    for (var index = 1; index < 3; index++) {
      final x = size.width * index / 3;
      final y = size.height * index / 3;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
