import 'dart:math';
import 'dart:ui';

double calculateAngle(Offset a, Offset b, Offset c) {
  final ab = Offset(a.dx - b.dx, a.dy - b.dy);
  final cb = Offset(c.dx - b.dx, c.dy - b.dy);

  final dot = (ab.dx * cb.dx + ab.dy * cb.dy);
  final magAB = sqrt(ab.dx * ab.dx + ab.dy * ab.dy);
  final magCB = sqrt(cb.dx * cb.dx + cb.dy * cb.dy);

  final angle = acos(dot / (magAB * magCB));
  return angle * 180 / pi;
}

double verticalAngle(Offset a, Offset b) {
  final dx = a.dx - b.dx;
  final dy = a.dy - b.dy;
  return atan2(dx, dy).abs() * 180 / pi;
}

Offset midpoint(Offset a, Offset b) {
  return Offset((a.dx + b.dx) / 2, (a.dy + b.dy) / 2);
}