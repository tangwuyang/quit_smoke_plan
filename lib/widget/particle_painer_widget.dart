import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:quit_smoke_plan/widget/particle.dart';
import 'package:quit_smoke_plan/widget/particleSpawner.dart';


class ParticlePainterWidget extends StatefulWidget {
  final Size widgetSize;
  ParticlePainterWidget({super.key, required this.widgetSize}) ;

  @override
  _ParticlePainterWidgetState createState() => _ParticlePainterWidgetState();
}

class _ParticlePainterWidgetState extends State<ParticlePainterWidget> {
  late Timer _timer;
  late ValueNotifier<double> _time;

  late ParticleSpawner particles;

  @override
  void initState() {
    super.initState();

    particles = new ParticleSpawner(size: widget.widgetSize);
    particles.createParticles(3);

    _time = ValueNotifier(0);

    // Setup timer.
    final begin = DateTime.now();
    _timer = Timer.periodic(
      Duration(
        microseconds: 1e6 ~/ 60, // 60 FPS
      ),
      (_) {
        _time.value += 1;
        if (_time.value % 70 == 0) {
          particles.createParticles(3);
        }

        particles.updateParticles();
      },
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    _time.dispose();
    super.dispose();
  }

  void createParticles(Size size) {
    final random = Random();
    double initialX = size.width / 2;
    double initialY = size.height / 2;

    for (int i = 0; i < 100; i++) {
      particles.particles.add(Particle(
        xval: initialX,
        yval: initialY,
        vvalX: random.nextDouble() * 2,
        vvalY: random.nextDouble() * 2, color: Colors.blue,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CustomPaint(
        willChange: true,
        painter: ParticlePainter(particleCount: 5, particles: particles),
        size: MediaQuery.of(context).size,
      ),
    );
  }
}
