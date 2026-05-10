import 'dart:math' as math;
import 'dart:ui';

class PoseMath {
  static double calculateAngle(Offset p1, Offset p2, Offset refPt) {
    // Mimics python cv2 dot product calculation:
    // p1_ref = p1 - ref_pt
    // p2_ref = p2 - ref_pt
    // costheta = dot(p1_ref, p2_ref) / (norm(p1_ref) * norm(p2_ref))
    // angle = arccos(costheta) * 180 / pi
    final p1Ref = Offset(p1.dx - refPt.dx, p1.dy - refPt.dy);
    final p2Ref = Offset(p2.dx - refPt.dx, p2.dy - refPt.dy);

    final dot = p1Ref.dx * p2Ref.dx + p1Ref.dy * p2Ref.dy;
    final norm1 = math.sqrt(p1Ref.dx * p1Ref.dx + p1Ref.dy * p1Ref.dy);
    final norm2 = math.sqrt(p2Ref.dx * p2Ref.dx + p2Ref.dy * p2Ref.dy);

    if (norm1 == 0 || norm2 == 0) return 0.0;

    double cosTheta = dot / (norm1 * norm2);
    cosTheta = cosTheta.clamp(-1.0, 1.0);

    return (math.acos(cosTheta) * 180.0 / math.pi);
  }

  static double calculateAngle3D(
    double aX,
    double aY,
    double aZ,
    double bX,
    double bY,
    double bZ,
    double cX,
    double cY,
    double cZ,
  ) {
    // ba = a - b
    // bc = c - b
    final baX = aX - bX;
    final baY = aY - bY;
    final baZ = aZ - bZ;

    final bcX = cX - bX;
    final bcY = cY - bY;
    final bcZ = cZ - bZ;

    final dot = baX * bcX + baY * bcY + baZ * bcZ;
    final normBA = math.sqrt(baX * baX + baY * baY + baZ * baZ);
    final normBC = math.sqrt(bcX * bcX + bcY * bcY + bcZ * bcZ);

    if (normBA == 0 || normBC == 0) return 0.0;

    double cosTheta = dot / (normBA * normBC);
    cosTheta = cosTheta.clamp(-1.0, 1.0);

    return (math.acos(cosTheta) * 180.0 / math.pi);
  }
}
