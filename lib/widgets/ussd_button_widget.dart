import 'dart:math';

import 'package:flutter/material.dart';

class QuartDeCerclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    const startAngle = -2 * pi / 2; // Angle de départ (0 degré)
    const endAngle = 0.5 * pi; // Angle de fin (90 degrés)

    final paint = Paint()
      ..color =
          const Color.fromARGB(47, 255, 255, 255) // Couleur du contour
      ..style = PaintingStyle
          .stroke // Style de dessin (contour seulement)
      ..strokeWidth = 15.0; // Épaisseur du contour

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      endAngle,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}

class USSDButtonWidget extends StatelessWidget {
  final void Function() onTap;
  final String title;
  final Color color;
  const USSDButtonWidget({
    super.key,
    required this.onTap,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            width: MediaQuery.sizeOf(context).width,
            padding: const EdgeInsets.symmetric(vertical: 50.0),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadiusDirectional.circular(15.0),
            ),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 28.0),
            ),
          ),
          Positioned(
            bottom: -75,
            right: -75,
            child: CustomPaint(
              painter: QuartDeCerclePainter(),
              size: const Size(150, 150),
            ),
          ),
        ],
      ),
    );
  }
}
