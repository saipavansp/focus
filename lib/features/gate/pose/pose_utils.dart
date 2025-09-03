import 'dart:math' as math;
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';

double angleBetween(Point3D a, Point3D b, Point3D c) {
  final abx = a.x - b.x;
  final aby = a.y - b.y;
  final cbx = c.x - b.x;
  final cby = c.y - b.y;
  final dot = abx * cbx + aby * cby;
  final mag1 = math.sqrt(abx * abx + aby * aby);
  final mag2 = math.sqrt(cbx * cbx + cby * cby);
  final cos = (mag1 * mag2) == 0 ? 1.0 : (dot / (mag1 * mag2)).clamp(-1.0, 1.0);
  return (math.acos(cos) * 180 / math.pi);
}


