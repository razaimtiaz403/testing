import 'package:test_task/modules/mood_screem/app_export.dart';

class Mood {
  final String name;
  final Color color;
  final String svgAsset;
  Mood({required this.name, required this.color, required this.svgAsset});
}

class MoodSelectorController extends GetxController {
  final List<Mood> moods = [
    Mood(name: "Calm", color: AppColors.moodColor1, svgAsset: AppAssets.clam),
    Mood(
      name: "Content",
      color: AppColors.moodColor2,
      svgAsset: AppAssets.content,
    ),
    Mood(
      name: "Peaceful",
      color: AppColors.moodColor3,
      svgAsset: AppAssets.peaceful,
    ),
    Mood(name: "Happy", color: AppColors.moodColor4, svgAsset: AppAssets.happy),
  ];

  double currentAngleRad = -pi / 2; // start at top
  late Mood selectedMood = moods[0];

  void updateIndicatorPosition(
    Offset localPosition,
    double centerX,
    double centerY,
  ) {
    final dx = localPosition.dx - centerX;
    final dy = localPosition.dy - centerY;

    double angle = atan2(dy, dx);
    if (angle < 0) angle += 2 * pi;

    // Adjust because 0 rad starts from right (3 o'clock)
    double adjustedAngle = angle - (-pi / 2);
    if (adjustedAngle < 0) adjustedAngle += 2 * pi;

    currentAngleRad = angle; // for indicator painting
    _updateSelectedMood(adjustedAngle);
    update(); // notify GetBuilder
  }

  void _updateSelectedMood(double adjustedAngle) {
    final segmentAngle = 2 * pi / moods.length;
    int index = (adjustedAngle / segmentAngle).floor() % moods.length;
    selectedMood = moods[index];
  }
}
