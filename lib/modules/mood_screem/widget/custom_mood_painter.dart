import 'package:test_task/modules/mood_screem/app_export.dart';

class CircularMoodPainter extends CustomPainter {
  final double currentAngleRad;
  final List<Mood> moods;
  final Color indicatorColor;
  final double borderWidth;
  final double indicatorRadius;
  final double tickLength;

  CircularMoodPainter({
    required this.currentAngleRad,
    required this.moods,
    this.indicatorColor = AppColors.moodIndicatorColor,
    this.borderWidth = 30,
    this.indicatorRadius = 15,
    this.tickLength = 5,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = min(size.width, size.height) / 2;

    // Draw color segments
    final segmentAngle = 2 * pi / moods.length;
    for (int i = 0; i < moods.length; i++) {
      final paint = Paint()
        ..color = moods[i].color
        ..style = PaintingStyle.stroke
        ..strokeWidth = borderWidth;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: outerRadius - borderWidth / 2),
        -pi / 2 + i * segmentAngle,
        segmentAngle,
        false,
        paint,
      );
    }

    // Draw ticks
    final tickPaint = Paint()
      // ignore: deprecated_member_use
      ..color = Colors.white.withOpacity(0.5)
      ..strokeWidth = 1;
    const totalTicks = 12;
    final angleBetweenTicks = 2 * pi / totalTicks;
    for (int i = 0; i < totalTicks; i++) {
      final angle = -pi / 2 + i * angleBetweenTicks;
      final start =
          center +
          Offset(
            (outerRadius - borderWidth + tickLength) * cos(angle),
            (outerRadius - borderWidth + tickLength) * sin(angle),
          );
      final end =
          center +
          Offset(
            (outerRadius - borderWidth) * cos(angle),
            (outerRadius - borderWidth) * sin(angle),
          );
      canvas.drawLine(start, end, tickPaint);
    }

    // Draw indicator
    final indX = center.dx + outerRadius * cos(currentAngleRad);
    final indY = center.dy + outerRadius * sin(currentAngleRad);
    final Paint indPaint = Paint()..color = indicatorColor;
    canvas.drawCircle(Offset(indX, indY), indicatorRadius, indPaint);
  }

  @override
  bool shouldRepaint(covariant CircularMoodPainter oldDelegate) {
    return oldDelegate.currentAngleRad != currentAngleRad;
  }
}
