import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

import '../core/app_constants.dart';
import '../widgets/app_scaffold.dart';

class TakePetPhotoScreen extends StatefulWidget {
  const TakePetPhotoScreen({super.key, required this.petName});

  final String petName;

  @override
  State<TakePetPhotoScreen> createState() => _TakePetPhotoScreenState();
}

class _TakePetPhotoScreenState extends State<TakePetPhotoScreen> {
  CameraController? _controller;
  List<CameraDescription> _cameras = const [];
  int _cameraIndex = 0;
  String? _capturedPath;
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
        if (mounted) {
          setState(() => _error = 'Kamera tidak tersedia.');
        }
        return;
      }

      _cameras = cameras;
      await _openCamera(0);
    } on CameraException catch (e) {
      if (mounted) {
        setState(
          () => _error = 'Kamera gagal dibuka: ${e.description ?? e.code}',
        );
      }
    }
  }

  Future<void> _openCamera(int index) async {
    final previous = _controller;
    _controller = null;
    await previous?.dispose();

    final controller = CameraController(
      _cameras[index],
      ResolutionPreset.medium,
      enableAudio: false,
    );

    try {
      await controller.initialize();
      if (!mounted) {
        await controller.dispose();
        return;
      }

      setState(() {
        _controller = controller;
        _cameraIndex = index;
        _error = null;
      });
    } on CameraException catch (e) {
      await controller.dispose();
      if (mounted) {
        setState(
          () => _error = 'Kamera gagal dibuka: ${e.description ?? e.code}',
        );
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
    if (controller == null ||
        !controller.value.isInitialized ||
        _capturing ||
        _capturedPath != null) {
      return;
    }

    setState(() => _capturing = true);
    try {
      final file = await controller.takePicture();
      if (mounted) {
        setState(() => _capturedPath = file.path);
      }
    } on CameraException catch (e) {
      if (mounted) {
        showMessage(context, 'Foto gagal diambil: ${e.description ?? e.code}');
      }
    } finally {
      if (mounted) {
        setState(() => _capturing = false);
      }
    }
  }

  Future<void> _pickFromGallery() async {
    try {
      final photo = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (photo != null && mounted) {
        setState(() => _capturedPath = photo.path);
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
      if (mounted) {
        setState(() => _flashOn = next);
      }
    } on CameraException catch (e) {
      if (mounted) {
        showMessage(context, 'Flash gagal diubah: ${e.description ?? e.code}');
      }
    }
  }

  Future<void> _switchCamera() async {
    if (_cameras.length < 2) {
      return;
    }

    final next = (_cameraIndex + 1) % _cameras.length;
    await _openCamera(next);
  }

  void _retake() {
    setState(() => _capturedPath = null);
  }

  void _confirm() {
    final path = _capturedPath;
    if (path != null) {
      Navigator.of(context).pop(path);
    }
  }

  @override
  Widget build(BuildContext context) {
    final capturedPath = _capturedPath;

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
                const SizedBox(width: 14),
                const Expanded(
                  child: Text(
                    'Take A Photo',
                    style: TextStyle(
                      color: ink,
                      fontSize: 19,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: _toggleFlash,
                  child: _flashOn
                      ? const Icon(Icons.flash_on, color: purple, size: 18)
                      : SvgPicture.asset(
                          'assets/figma/zap_off.svg',
                          width: 18,
                          height: 18,
                        ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 16,
            top: 86,
            width: 260,
            height: 358,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (capturedPath != null)
                    Image.file(
                      File(capturedPath),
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
                    )
                  else
                    Container(
                      color: const Color(0xFF41CDBD),
                      child:
                          _controller != null &&
                              _controller!.value.isInitialized
                          ? CameraPreview(_controller!)
                          : Center(
                              child: _error == null
                                  ? const CircularProgressIndicator(
                                      color: purple,
                                    )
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
                    child: CustomPaint(painter: _PhotoGridPainter()),
                  ),
                  if (capturedPath == null)
                    const Positioned(
                      left: 88,
                      top: 133,
                      width: 84,
                      height: 84,
                      child: IgnorePointer(
                        child: CustomPaint(painter: _DashedFocusFramePainter()),
                      ),
                    ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 24,
            top: 465,
            width: 244,
            child: Text(
              capturedPath == null ? 'PHOTO' : 'PHOTO READY',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: purple,
                fontSize: 12,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          Positioned(
            left: 35,
            top: 504,
            width: 222,
            height: 68,
            child: capturedPath == null
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: _pickFromGallery,
                        child: SizedBox(
                          width: 40,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                'assets/figma/images.svg',
                                width: 23,
                                height: 23,
                              ),
                              SizedBox(height: 5),
                              Text(
                                'Gallery',
                                style: TextStyle(color: purple, fontSize: 9),
                              ),
                            ],
                          ),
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
                        onTap: _switchCamera,
                        child: SizedBox(
                          width: 40,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                'assets/figma/switch_camera.svg',
                                width: 23,
                                height: 23,
                              ),
                              SizedBox(height: 5),
                              Text(
                                'Switch',
                                style: TextStyle(color: purple, fontSize: 9),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  )
                : Center(
                    child: GestureDetector(
                      onTap: _confirm,
                      child: Container(
                        width: 64,
                        height: 64,
                        decoration: const BoxDecoration(
                          color: purple,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.check,
                          color: Colors.white,
                          size: 34,
                        ),
                      ),
                    ),
                  ),
          ),
          Positioned(
            left: 24,
            top: 592,
            width: 244,
            child: capturedPath == null
                ? Text(
                    'A new photo for ${widget.petName}’s profile.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Color(0xFF868397),
                      fontSize: 11,
                    ),
                  )
                : GestureDetector(
                    onTap: _retake,
                    child: const Text(
                      'Retake photo',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: purple,
                        fontSize: 12,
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

class _PhotoGridPainter extends CustomPainter {
  const _PhotoGridPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.25)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    final vertical = size.width / 3;
    final horizontal = size.height / 3;

    canvas.drawLine(Offset(vertical, 0), Offset(vertical, size.height), paint);
    canvas.drawLine(
      Offset(vertical * 2, 0),
      Offset(vertical * 2, size.height),
      paint,
    );
    canvas.drawLine(
      Offset(0, horizontal),
      Offset(size.width, horizontal),
      paint,
    );
    canvas.drawLine(
      Offset(0, horizontal * 2),
      Offset(size.width, horizontal * 2),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DashedFocusFramePainter extends CustomPainter {
  const _DashedFocusFramePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0.75, 0.75, size.width - 1.5, size.height - 1.5),
          const Radius.circular(14),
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
