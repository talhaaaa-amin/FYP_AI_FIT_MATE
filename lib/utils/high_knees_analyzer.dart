import 'package:flutter/material.dart';

class HighKneesAnalysisResult {
  const HighKneesAnalysisResult({
    required this.reps,
    required this.stage,
    required this.status,
    required this.color,
    required this.streak,
    required this.maxStreak,
    required this.activeAngle,
    required this.leftAngle,
    required this.rightAngle,
  });

  final int reps;
  final String stage;
  final String status;
  final Color color;
  final int streak;
  final int maxStreak;
  final double activeAngle;
  final double leftAngle;
  final double rightAngle;
}

class HighKneesAnalyzer {
  int reps = 0;
  String _stage = 'Down';
  List<String> _stateSeq = [];
  bool _incorrectPosture = false;
  bool _failedAlternating = false;

  int streak = 0;
  int maxStreak = 0;
  String? _lastLegLifted;
  String? _currentLiftedLeg;

  void reset() {
    reps = 0;
    _stage = 'Down';
    _stateSeq = [];
    _incorrectPosture = false;
    _failedAlternating = false;
    streak = 0;
    maxStreak = 0;
    _lastLegLifted = null;
    _currentLiftedLeg = null;
  }

  HighKneesAnalysisResult analyze({
    required double leftAngle,
    required double rightAngle,
    required double leftKneeBend3D,
    required double rightKneeBend3D,
    required double torsoLateralLean,
    required double torsoBackwardLeanZ,
    required void Function(String) onSpeak,
  }) {
    String currentStatus = "Good Form";
    Color currentColor = Colors.green;

    double activeAngle;
    double activeKneeBend;
    String liftingLeg;

    if (leftAngle < rightAngle) {
      activeAngle = leftAngle;
      activeKneeBend = leftKneeBend3D;
      liftingLeg = "Left";
    } else {
      activeAngle = rightAngle;
      activeKneeBend = rightKneeBend3D;
      liftingLeg = "Right";
    }

    if (activeAngle < 145) {
      _currentLiftedLeg = liftingLeg;
    }

    String? state;
    if (activeAngle >= 150 && activeAngle <= 180) {
      state = 's1';
    } else if (activeAngle >= 105 && activeAngle <= 145) {
      state = 's2';
    } else if (activeAngle >= 10 && activeAngle <= 100) {
      state = 's3';
    }

    if (state == 's2') {
      if ((!_stateSeq.contains('s3') && _stateSeq.where((e) => e == 's2').isEmpty) ||
          (_stateSeq.contains('s3') && _stateSeq.where((e) => e == 's2').length == 1)) {
        _stateSeq.add(state!);
      }
    } else if (state == 's3') {
      if (!_stateSeq.contains('s3') && _stateSeq.contains('s2')) {
        _stateSeq.add(state!);
      }
    }

    if (state == 's1') {
      _stage = "Down";
      if (_stateSeq.length == 3 && !_incorrectPosture) {
        reps++;
        streak++;
        if (streak > maxStreak) {
          maxStreak = streak;
        }
        onSpeak("$streak");
        currentStatus = "Good Form";
        _lastLegLifted = _currentLiftedLeg;
      } else if (_stateSeq.isNotEmpty) {
        streak = 0;
        currentColor = Colors.red;
        if (!_stateSeq.contains('s3')) {
          currentStatus = "KNEE HIGHER";
          onSpeak("Knee higher");
        } else if (_failedAlternating) {
          currentStatus = "STREAK LOST";
          onSpeak("Streak lost");
        } else if (_incorrectPosture) {
          currentStatus = "INVALID FORM";
          onSpeak("Streak lost");
        } else {
          currentStatus = "Invalid Rep";
          onSpeak("Invalid rep");
        }
      }
      _stateSeq.clear();
      _incorrectPosture = false;
      _failedAlternating = false;
    } else {
      if (state == 's2') _stage = "Lifting";
      if (state == 's3') _stage = "High";

      if (state == 's3' && streak > 0 && _currentLiftedLeg == _lastLegLifted) {
        currentStatus = "WRONG LEG";
        currentColor = Colors.red;
        _incorrectPosture = true;
        _failedAlternating = true;
      } else if ((state == 's2' || state == 's3') && activeKneeBend > 120) {
        currentStatus = "BEND YOUR KNEE";
        currentColor = Colors.red;
        _incorrectPosture = true;
      } else if (torsoBackwardLeanZ > 0.60) {
        currentStatus = "DON'T LEAN BACK";
        currentColor = Colors.red;
        _incorrectPosture = true;
      } else if (torsoLateralLean > 25) {
        currentStatus = "KEEP TORSO STRAIGHT";
        currentColor = Colors.red;
        _incorrectPosture = true;
      }

      if (currentStatus != "Good Form") {
        onSpeak(currentStatus.toLowerCase());
      }
    }

    return HighKneesAnalysisResult(
      reps: reps,
      stage: _stage,
      status: currentStatus,
      color: currentColor,
      streak: streak,
      maxStreak: maxStreak,
      activeAngle: activeAngle,
      leftAngle: leftAngle,
      rightAngle: rightAngle,
    );
  }
}

