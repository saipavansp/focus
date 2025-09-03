import 'package:flutter_test/flutter_test.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:focus_application/features/gate/pose/pose_utils.dart';

void main() {
  test('angleBetween returns ~180 for straight line', () {
    final a = const Point3D(0, 0, 0);
    final b = const Point3D(1, 0, 0);
    final c = const Point3D(2, 0, 0);
    final angle = angleBetween(a, b, c);
    expect((angle - 180).abs() < 1e-3, true);
  });
}


