import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';

class PushupCounterScreen extends StatefulWidget {
  final int targetReps;
  const PushupCounterScreen({Key? key, required this.targetReps}) : super(key: key);

  @override
  State<PushupCounterScreen> createState() => _PushupCounterScreenState();
}

class _PushupCounterScreenState extends State<PushupCounterScreen> {
  CameraController? _cameraController;
  late final PoseDetector _poseDetector;
  bool _processing = false;
  int _reps = 0;
  bool _down = false;
  int _lastRepMs = 0;
  String _status = 'Get ready';

  @override
  void initState() {
    super.initState();
    _poseDetector = PoseDetector(options: PoseDetectorOptions(model: PoseDetectionModel.base));
    _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      final camera = cameras.firstWhere((c) => c.lensDirection == CameraLensDirection.front,
          orElse: () => cameras.firstWhere((c) => c.lensDirection == CameraLensDirection.back, orElse: () => cameras.first));
      final controller = CameraController(camera, ResolutionPreset.medium, enableAudio: false, imageFormatGroup: ImageFormatGroup.yuv420);
      await controller.initialize();
      await controller.startImageStream(_processImage);
      setState(() => _cameraController = controller);
    } catch (e) {
      setState(() => _status = 'Camera error');
    }
  }

  Future<void> _processImage(CameraImage image) async {
    if (_processing) return;
    _processing = true;
    try {
      final bytes = _concatenatePlanes(image.planes);
      final rotation = _inputImageRotationFrom(_cameraController!.description.sensorOrientation);
      final format = InputImageFormat.yuv420;
      final metadata = InputImageMetadata(
        size: Size(image.width.toDouble(), image.height.toDouble()),
        rotation: rotation,
        format: format,
        bytesPerRow: image.planes.first.bytesPerRow,
      );
      final input = InputImage.fromBytes(bytes: bytes, metadata: metadata);
      final poses = await _poseDetector.processImage(input);
      _updateRepsFromPoses(poses);
    } catch (_) {
      // ignore frame errors
    } finally {
      _processing = false;
    }
  }

  void _updateRepsFromPoses(List<Pose> poses) {
    if (poses.isEmpty) return;
    final pose = poses.first;
    // Average elbows when both present
    final left = _angleFor(pose, PoseLandmarkType.leftShoulder, PoseLandmarkType.leftElbow, PoseLandmarkType.leftWrist);
    final right = _angleFor(pose, PoseLandmarkType.rightShoulder, PoseLandmarkType.rightElbow, PoseLandmarkType.rightWrist);
    final double? angle = (left != null && right != null) ? (left + right) / 2 : (left ?? right);
    if (angle == null) return;
    final now = DateTime.now().millisecondsSinceEpoch;
    // Down when < 90°, up when > 160° with 400ms debounce
    if (angle < 90) {
      _down = true;
      _status = 'Down';
    } else if (angle > 160 && _down) {
      if (now - _lastRepMs > 400) {
        _reps++;
        _lastRepMs = now;
        _down = false;
        _status = 'Up ($_reps/${widget.targetReps})';
        if (_reps >= widget.targetReps) {
          _finish();
        }
        setState(() {});
      }
    }
  }

  double? _angleFor(Pose pose, PoseLandmarkType a, PoseLandmarkType b, PoseLandmarkType c) {
    final la = pose.landmarks[a];
    final lb = pose.landmarks[b];
    final lc = pose.landmarks[c];
    if (la == null || lb == null || lc == null) return null;
    return _angleXY(la.x, la.y, lb.x, lb.y, lc.x, lc.y);
  }

  double _angleXY(double ax, double ay, double bx, double by, double cx, double cy) {
    final abx = ax - bx;
    final aby = ay - by;
    final cbx = cx - bx;
    final cby = cy - by;
    final dot = abx * cbx + aby * cby;
    final mag1 = math.sqrt(abx * abx + aby * aby);
    final mag2 = math.sqrt(cbx * cbx + cby * cby);
    final cos = (mag1 * mag2) == 0 ? 1.0 : (dot / (mag1 * mag2)).clamp(-1.0, 1.0);
    return (math.acos(cos) * 180 / math.pi);
  }

  Uint8List _concatenatePlanes(List<Plane> planes) {
    final builder = BytesBuilder(copy: false);
    for (final Plane plane in planes) {
      builder.add(plane.bytes);
    }
    return builder.toBytes();
  }

  InputImageRotation _inputImageRotationFrom(int sensorOrientation) {
    switch (sensorOrientation) {
      case 90:
        return InputImageRotation.rotation90deg;
      case 180:
        return InputImageRotation.rotation180deg;
      case 270:
        return InputImageRotation.rotation270deg;
      case 0:
      default:
        return InputImageRotation.rotation0deg;
    }
  }

  Future<void> _finish() async {
    await _cameraController?.stopImageStream();
    if (mounted) Navigator.of(context).maybePop(_reps);
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _poseDetector.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pushups')),
      body: Column(
        children: [
          if (_cameraController?.value.isInitialized == true)
            AspectRatio(
              aspectRatio: _cameraController!.value.aspectRatio,
              child: CameraPreview(_cameraController!),
            )
          else
            const Expanded(child: Center(child: CircularProgressIndicator())),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text('$_status  Reps: $_reps/${widget.targetReps}')
          ),
        ],
      ),
    );
  }
}


