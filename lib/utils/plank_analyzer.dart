import 'package:flutter/material.dart';

class PlankConfig {
  const PlankConfig({
    this.smoothingFactor = 0.5,
    this.minKneeAngle = 150,
    this.maxHipLineOffset = 0.06,
  });

  final double smoothingFactor;
  final double minKneeAngle;
  // Normalized by shoulder-ankle distance.
  // Positive offset means hip is below the line (sagging).
  final double maxHipLineOffset;
}

class PlankAnalysisResult {
  const PlankAnalysisResult({
    required this.status,
    required this.color,
    required this.hipAngle,
    required this.kneeAngle,
    required this.elbowAngle,
    required this.isBad,
  });

  final String status;
  final Color color;
  final double hipAngle;
  final double kneeAngle;
  final double elbowAngle;
  final bool isBad;
}

class PlankAnalyzer {
  PlankAnalyzer({PlankConfig? config}) : _config = config ?? const PlankConfig();

  final PlankConfig _config;

  double? _prevHip;
  double? _prevKnee;
  double? _prevElbow;
  double? _prevHipLineOffset;

  PlankAnalysisResult analyze({
    required double rawHipAngle,
    required double rawKneeAngle,
    required double rawElbowAngle,
    double? rawHipLineOffset,
  }) {
    final s = _config.smoothingFactor;

    _prevHip ??= rawHipAngle;
    _prevKnee ??= rawKneeAngle;
    _prevElbow ??= rawElbowAngle;
    if (rawHipLineOffset != null) {
      _prevHipLineOffset ??= rawHipLineOffset;
    }

    final hipAngle = _prevHip! * (1 - s) + rawHipAngle * s;
    final kneeAngle = _prevKnee! * (1 - s) + rawKneeAngle * s;
    final elbowAngle = _prevElbow! * (1 - s) + rawElbowAngle * s;

    final double? hipLineOffset = rawHipLineOffset == null
      ? null
      : _prevHipLineOffset! * (1 - s) + rawHipLineOffset * s;

    _prevHip = hipAngle;
    _prevKnee = kneeAngle;
    _prevElbow = elbowAngle;
    _prevHipLineOffset = hipLineOffset;

    final (status, color, isBad) = _getPlankStatus(
      hipAngle: hipAngle,
      kneeAngle: kneeAngle,
      hipLineOffset: hipLineOffset,
    );

    return PlankAnalysisResult(
      status: status,
      color: color,
      hipAngle: hipAngle,
      kneeAngle: kneeAngle,
      elbowAngle: elbowAngle,
      isBad: isBad,
    );
  }

  (String, Color, bool) _getPlankStatus({
    required double hipAngle,
    required double kneeAngle,
    required double? hipLineOffset,
  }) {
    const good = Colors.green;
    const bad = Colors.red;

    if (kneeAngle < _config.minKneeAngle) {
      return ('Keep Knees Straight!', bad, true);
    }

    final withinHipLine = hipLineOffset == null ||
        hipLineOffset.abs() <= _config.maxHipLineOffset;

    if (160 <= hipAngle && hipAngle <= 180 && withinHipLine) {
      return ('Perfect Form', good, false);
    }

    // If we have line info, we can reliably distinguish sagging vs piking.
    if (hipLineOffset != null) {
      if (hipLineOffset > _config.maxHipLineOffset) {
        return ('Hips Too Low! (Lift Hips)', bad, true);
      }
      if (hipLineOffset < -_config.maxHipLineOffset) {
        return ('Hips Too High!', bad, true);
      }
    }

    // Fallback if line offset isn't available.
    if (hipAngle > 155) {
      return ('Hips Too Low! (Lift Hips)', bad, true);
    }

    return ('Hips Too High!', bad, true);
  }

  void resetSmoothing() {
    _prevHip = null;
    _prevKnee = null;
    _prevElbow = null;
    _prevHipLineOffset = null;
  }
}
