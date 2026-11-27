import 'package:flutter/material.dart';

/// A font-independent navigation arrow, including in cached web releases.
class DirectionsIcon extends StatelessWidget {
  const DirectionsIcon({super.key, this.size = 20});

  final double size;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: CustomPaint(
      painter: _DirectionsPainter(IconTheme.of(context).color ?? Colors.black),
    ),
  );
}

class _DirectionsPainter extends CustomPainter {
  const _DirectionsPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path =
        Path()
          ..moveTo(size.width * .85, size.height * .15)
          ..lineTo(size.width * .60, size.height * .85)
          ..lineTo(size.width * .44, size.height * .56)
          ..lineTo(size.width * .15, size.height * .40)
          ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_DirectionsPainter oldDelegate) =>
      color != oldDelegate.color;
}
