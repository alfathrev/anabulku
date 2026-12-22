import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

import '../core/app_constants.dart';
import '../widgets/app_scaffold.dart';
import 'visible_condition_scan_review_screen.dart';

class VisibleConditionScanScreen extends StatefulWidget {
  const VisibleConditionScanScreen({super.key});

  @override
  State<VisibleConditionScanScreen> createState() =>
      _VisibleConditionScanScreenState();
}

class _VisibleConditionScanScreenState
    extends State<VisibleConditionScanScreen> {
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
        if (mounted) {
          setState(() => _error = 'Kamera tidak tersedia.');
        }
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

      setState(() => _controller = controller);
    } on CameraException catch (e) {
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

  Future<void> _openReview(String photoPath) async {
    if (!mounted) {
      return;
    }

    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => VisibleConditionScanReviewScreen(photoPath: photoPath),
      ),
    );
  }

  Future<void> _capture() async {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized || _capturing) {
      return;
    }

    setState(() => _capturing = true);
    try {
      final file = await controller.takePicture();
      await _openReview(file.path);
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
      if (photo != null) {
        await _openReview(photo.path);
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

  @override
  Widget build(BuildContext context) {
    final controller = _controller;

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
                    'assets/figma/x.svg',
                    width: 18,
                    height: 18,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Skin & coat scan',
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
            const SizedBox(height: 14),
            const _SafetyNotice(),
            const SizedBox(height: 14),
            Container(
              height: 265,
              decoration: BoxDecoration(
                color: const Color(0xFF41CDBD),
                border: Border.all(color: Colors.white, width: 2),
                borderRadius: BorderRadius.circular(24),
              ),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (controller != null && controller.value.isInitialized)
                    CameraPreview(controller)
                  else
                    Center(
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
                  const IgnorePointer(
                    child: CustomPaint(painter: _AreaGuidePainter()),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Frame the affected area',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: ink,
                fontSize: 14,
                fontWeight: FontWeight.w900,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Use good light. Keep a little distance. Do not disturb a painful area.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF655F79),
                fontSize: 11,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 68,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _CaptureAction(
                    icon: 'assets/figma/images.svg',
                    label: 'Gallery',
                    onTap: _pickFromGallery,
                  ),
                  GestureDetector(
                    onTap: _capturing ? null : _capture,
                    behavior: HitTestBehavior.opaque,
                    child: SvgPicture.asset(
                      'assets/figma/scan_shutter.svg',
                      width: 64,
                      height: 64,
                    ),
                  ),
                  _CaptureAction(
                    icon: 'assets/figma/zap_off.svg',
                    label: _flashOn ? 'Flash on' : 'Flash off',
                    onTap: _toggleFlash,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Health screening, not a breed scanner',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: purple,
                fontSize: 11,
                fontWeight: FontWeight.w900,
                height: 1.35,
              ),
            ),
          ],
        ),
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
              'Visible external issues only. Cannot assess internal illness or diagnose disease.',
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

class _CaptureAction extends StatelessWidget {
  const _CaptureAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final String icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 44,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(icon, width: 23, height: 23),
            const SizedBox(height: 5),
            Text(label, style: const TextStyle(color: purple, fontSize: 9)),
          ],
        ),
      ),
    );
  }
}

class _AreaGuidePainter extends CustomPainter {
  const _AreaGuidePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    final rect = Rect.fromCenter(
      center: Offset(size.width / 2, size.height / 2),
      width: 112,
      height: 112,
    );
    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(rect, const Radius.circular(18)));

    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        canvas.drawPath(metric.extractPath(distance, distance + 8), paint);
        distance += 13;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
