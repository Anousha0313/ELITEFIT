import 'dart:math';
import 'dart:ui';

/// ═══════════════════════════════════════════════════════════
/// Base class
/// ═══════════════════════════════════════════════════════════
abstract class BaseExercise {
  String name = "Exercise";
  int reps = 0;
  String stage = "up"; // "up" | "down"

  void reset() {
    reps = 0;
    stage = "up";
  }

  void countRep(String newStage) {
    if (newStage != stage) {
      if (newStage == "up" && stage == "down") {
        reps++;
      }
      stage = newStage;
    }
  }

  Map<String, dynamic> analyse(Map<String, Offset> joints);
}

/// ═══════════════════════════════════════════════════════════
/// Helper functions
/// ═══════════════════════════════════════════════════════════

double calculateAngle(Offset a, Offset b, Offset c) {
  final ab = Offset(a.dx - b.dx, a.dy - b.dy);
  final cb = Offset(c.dx - b.dx, c.dy - b.dy);

  final dot = ab.dx * cb.dx + ab.dy * cb.dy;
  final mag = ab.distance * cb.distance;

  if (mag == 0) return 0;

  double angle = acos((dot / mag).clamp(-1.0, 1.0)) * (180 / pi);
  return angle;
}

double verticalAngle(Offset shoulder, Offset hip) {
  final dx = shoulder.dx - hip.dx;
  final dy = shoulder.dy - hip.dy;
  return atan2(dx, dy).abs() * (180 / pi);
}

Offset midpoint(Offset a, Offset b) {
  return Offset((a.dx + b.dx) / 2, (a.dy + b.dy) / 2);
}

/// ═══════════════════════════════════════════════════════════
/// Squat Exercise
/// ═══════════════════════════════════════════════════════════
class SquatExercise extends BaseExercise {
  SquatExercise() {
    name = "Squat";
  }

  @override
  Map<String, dynamic> analyse(Map<String, Offset> j) {
    if (!j.containsKey("hip") ||
        !j.containsKey("knee") ||
        !j.containsKey("ankle") ||
        !j.containsKey("shoulder")) {
      return {"msg": "Show full body", "ok": false};
    }

    final hip = j["hip"]!;
    final knee = j["knee"]!;
    final ankle = j["ankle"]!;
    final shoulder = j["shoulder"]!;

    double kneeAngle = calculateAngle(hip, knee, ankle);
    double backTilt = verticalAngle(shoulder, hip);

    // Rep counting
    if (kneeAngle <= 100) {
      countRep("down");
    } else if (kneeAngle >= 160) {
      countRep("up");
    }

    // Posture checks
    if (backTilt > 25) {
      return {"msg": "Straighten your back!", "ok": false};
    }

    if (stage == "down") {
      if (kneeAngle < 70) {
        return {"msg": "Too deep – rise slightly", "ok": false};
      }
      if (kneeAngle > 100) {
        return {"msg": "Go lower for full squat", "ok": false};
      }
    }

    return {"msg": "Correct squat posture!", "ok": true};
  }
}

/// ═══════════════════════════════════════════════════════════
/// Push-Up Exercise
/// ═══════════════════════════════════════════════════════════
class PushUpExercise extends BaseExercise {
  PushUpExercise() {
    name = "Push-up";
  }

  @override
  Map<String, dynamic> analyse(Map<String, Offset> j) {
    if (!j.containsKey("shoulder") ||
        !j.containsKey("elbow") ||
        !j.containsKey("wrist") ||
        !j.containsKey("hip") ||
        !j.containsKey("ankle")) {
      return {"msg": "Show upper body", "ok": false};
    }

    final shoulder = j["shoulder"]!;
    final elbow = j["elbow"]!;
    final wrist = j["wrist"]!;
    final hip = j["hip"]!;
    final ankle = j["ankle"]!;

    double elbowAngle = calculateAngle(shoulder, elbow, wrist);
    double bodyAngle = calculateAngle(shoulder, hip, ankle);

    // Rep counting
    if (elbowAngle < 90) {
      countRep("down");
    } else if (elbowAngle > 160) {
      countRep("up");
    }

    double bodyDeviation = (180 - bodyAngle).abs();

    if (bodyDeviation > 20) {
      return {"msg": "Keep your body straight!", "ok": false};
    }

    if (stage == "down" && elbowAngle > 90) {
      return {"msg": "Go lower – chest near floor", "ok": false};
    }

    return {"msg": "Correct push-up form!", "ok": true};
  }
}

/// ═══════════════════════════════════════════════════════════
/// Bicep Curl Exercise
/// ═══════════════════════════════════════════════════════════
class BicepCurlExercise extends BaseExercise {
  BicepCurlExercise() {
    name = "Bicep Curl";
  }

  @override
  Map<String, dynamic> analyse(Map<String, Offset> j) {
    if (!j.containsKey("shoulder") ||
        !j.containsKey("elbow") ||
        !j.containsKey("wrist")) {
      return {"msg": "Show one arm", "ok": false};
    }

    final shoulder = j["shoulder"]!;
    final elbow = j["elbow"]!;
    final wrist = j["wrist"]!;

    double elbowAngle = calculateAngle(shoulder, elbow, wrist);

    // Rep counting
    if (elbowAngle > 150) {
      countRep("down");
    } else if (elbowAngle < 50) {
      countRep("up");
    }

    // Elbow flare (approx using x distance)
    double flare = (shoulder.dx - elbow.dx).abs();

    if (flare > 60) {
      return {"msg": "Keep elbow close to body!", "ok": false};
    }

    if (stage == "up" && elbowAngle > 80) {
      return {"msg": "Curl all the way up!", "ok": false};
    }

    return {"msg": "Good curl form!", "ok": true};
  }
}

/// ═══════════════════════════════════════════════════════════
/// Factory (like Python version)
/// ═══════════════════════════════════════════════════════════

BaseExercise getExercise(String key) {
  switch (key) {
    case "1":
      return SquatExercise();
    case "2":
      return PushUpExercise();
    case "3":
      return BicepCurlExercise();
    default:
      throw Exception("Invalid exercise key");
  }
}