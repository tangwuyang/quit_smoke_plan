import 'dart:math';

import 'package:flutter/material.dart';
import 'package:quit_smoke_plan/widget/particleSpawner.dart';

class ParticlePainter extends CustomPainter {
  final int particleCount;
  int particleRadius = 3;
  int sprayRadius = 100;

  ParticleSpawner particles;
  late Paint mPaint;
  late Paint bgPaint;

  ParticlePainter({required this.particleCount, required this.particles})
    : super(repaint: particles) {
    mPaint = new Paint();
    bgPaint = new Paint()..color = Color.fromARGB(120, 145, 132, 245);
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (particles == null) return;

    for (final particle in particles.particles) {
      _drawParticle(particle, canvas);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }

  _drawParticle(Particle particle, Canvas canvas) {
    final random = Random();
    canvas.drawOval(
      Rect.fromLTWH(particle.x, particle.y, particle.r, particle.r),
      Paint()..color = particle.color,
    );
  }
}

class Particle {
  late double vX;
  late double vY;

  late double x;
  late double y;
  double r = 3;
  final Color color;

  Particle({
    double xval = 0,
    double yval = 0,
    double avalX = 0,
    double avalY = 0,
    double vvalX = 0,
    double vvalY = 0,
    required this.color,
  }) {
    x = xval;
    y = yval;
    vX = vvalX;
    vY = vvalY;
  }

  update() {
    x += vX;
    y += vY;

    vX *= 0.99;
    vY *= 0.99;
  }
}
