import 'package:flutter/material.dart';

class LateralRaiseConfig {
  const LateralRaiseConfig({
    this.smoothingFactor = 0.5,
    this.stageDownThreshold = 35,
    this.stageUpThreshold = 80,
    this.streakFramesRequired = 3,
    this.elbowBentThreshold = 145,
    this.backSwingThreshold = 20,
    this.checkFormHeightThreshold = 50,
  });

  final double smoothingFactor;
  final double stageDownThreshold;
  final double stageUpThreshold;
  final int streakFramesRequired;
  final double elbowBentThreshold;
  final double backSwingThreshold;
  final double checkFormHeightThreshold;
}

class LateralRaiseAnalysisResult {
  const LateralRaiseAnalysisResult({
    required this.status,
    required this.color,
    required this.reps,
    required this.stage,
    required this.lElevation,
    required this.rElevation,
    required this.torsoAngle,
    required this.isBad,
  });

  final String status;
  final Color color;
  final int reps;
  final String stage;
  final double lElevation;
  final double rElevation;
  final double torsoAngle;
  final bool isBad;
}

class LateralRaiseAnalyzer {
  LateralRaiseAnalyzer({LateralRaiseConfig? config}) : _config = config ?? const LateralRaiseConfig();

  final LateralRaiseConfig _config;

  int reps = 0;
  String stage = 'down';
  int _upStreak = 0;
  int _downStreak = 0;

  double? _prevLElev;
  double? _prevRElev;
  double? _prevLForm;
  double? _prevRForm;
  double? _prevTorso;

  LateralRaiseAnalysisResult analyze({
    required double rawLElev,
    required double rawRElev,
    required double rawLForm,
    required double rawRForm,
    required double rawTorso,
  }) {
    final s = _config.smoothingFactor;

    _prevLElev ??= rawLElev;
    _prevRElev ??= rawRElev;
    _prevLForm ??= rawLForm;
    _prevRForm ??= rawRForm;
    _prevTorso ??= rawTorso;

    final lElev = _prevLElev! * (1 - s) + rawLElev * s;
    final rElev = _prevRElev! * (1 - s) + rawRElev * s;
    final lForm = _prevLForm! * (1 - s) + rawLForm * s;
    final rForm = _prevRForm! * (1 - s) + rawRForm * s;
    final torsoAngle = _prevTorso! * (1 - s) + rawTorso * s;

    _prevLElev = lElev;
    _prevRElev = rElev;
    _prevLForm = lForm;
    _prevRForm = rForm;
    _prevTorso = torsoAngle;

    // Rep Counting Logic
    if (lElev > _config.stageUpThreshold && rElev > _config.stageUpThreshold) {
      _upStreak++;
      _downStreak = 0;
      if (stage == 'down' && _upStreak >= _config.streakFramesRequired) {
        stage = 'up';
      }
    } else if (lElev < _config.stageDownThreshold && rElev < _config.stageDownThreshold) {
      _downStreak++;
      _upStreak = 0;
      if (stage == 'up' && _downStreak >= _config.streakFramesRequired) {
        stage = 'down';
        reps++;
      }
    } else {
      _upStreak = 0;
      _downStreak = 0;
    }

    final (status, color, isBad) = _getFormStatus(
      lElev: lElev,
      rElev: rElev,
      lForm: lForm,
      rForm: rForm,
      torsoAngle: torsoAngle,
    );

    return LateralRaiseAnalysisResult(
      status: status,
      color: color,
      reps: reps,
      stage: stage,
      lElevation: lElev,
      rElevation: rElev,
      torsoAngle: torsoAngle,
      isBad: isBad,
    );
  }

  (String, Color, bool) _getFormStatus({
    required double lElev,
    required double rElev,
    required double lForm,
    required double rForm,
    required double torsoAngle,
  }) {
    if (180 - torsoAngle > _config.backSwingThreshold) {
      return ("Don't Swing! Keep Torso Still", Colors.orange, true);
    }

    final checkLeft = lElev > _config.checkFormHeightThreshold;
    final checkRight = rElev > _config.checkFormHeightThreshold;

    final leftArmBad = checkLeft && (lForm < _config.elbowBentThreshold);
    final rightArmBad = checkRight && (rForm < _config.elbowBentThreshold);

    if (leftArmBad || rightArmBad) {
      return ('Straighten Arms!', Colors.red, true);
    }

    return ('Good Form', Colors.green, false);
  }

  void reset() {
    reps = 0;
    stage = 'down';
    _upStreak = 0;
    _downStreak = 0;
    _prevLElev = null;
    _prevRElev = null;
    _prevLForm = null;
    _prevRForm = null;
    _prevTorso = null;
  }
}
