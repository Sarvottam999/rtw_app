import 'dart:math';

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Star-field + soft galaxy glow, painted once (cached by RepaintBoundary).
class SpaceBackground extends StatelessWidget {
  const SpaceBackground({super.key, this.child});
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const RepaintBoundary(
          child: CustomPaint(painter: _SpacePainter(), size: Size.infinite),
        ),
        ?child,
      ],
    );
  }
}

class _SpacePainter extends CustomPainter {
  const _SpacePainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = AppColors.spaceBg);

    // Soft galaxy band (diagonal glow).
    final glow = Paint()
      ..shader =
          const RadialGradient(colors: [Color(0x336B5A48), Color(0x00000000)])
              .createShader(
                Rect.fromCenter(
                  center: Offset(size.width * 0.62, size.height * 0.55),
                  width: size.width * 1.1,
                  height: size.height * 0.5,
                ),
              );
    canvas.save();
    canvas.translate(size.width * 0.62, size.height * 0.55);
    canvas.rotate(-0.6);
    canvas.translate(-size.width * 0.62, -size.height * 0.55);
    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(size.width * 0.62, size.height * 0.55),
        width: size.width * 1.1,
        height: size.height * 0.5,
      ),
      glow,
    );
    canvas.restore();

    final rnd = Random(7);
    final star = Paint();
    for (var i = 0; i < 260; i++) {
      final r = rnd.nextDouble();
      star.color = Colors.white.withValues(alpha: 0.2 + rnd.nextDouble() * 0.7);
      canvas.drawCircle(
        Offset(rnd.nextDouble() * size.width, rnd.nextDouble() * size.height),
        r > 0.96 ? 1.3 : (r > 0.7 ? 0.8 : 0.5),
        star,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
