import 'dart:math' as math;
import 'dart:ui';

class PoseMath {
  static double calculateAngle(Offset a, Offset b, Offset c) {
    final radians =
        math.atan2(c.dy - b.dy, c.dx - b.dx) -
        math.atan2(a.dy - b.dy, a.dx - b.dx);

    var angle = (radians * 180.0 / math.pi).abs();
    if (angle > 180.0) {
      angle = 360.0 - angle;
    }
    return angle;
  }
}
