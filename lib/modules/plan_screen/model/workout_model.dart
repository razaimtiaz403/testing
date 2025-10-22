// models/workout_model.dart
import 'package:test_task/modules/plan_screen/app_export.dart';

class Workout {
  final String id;
  final String title;
  final String duration;
  final String workoutType;
  final Color highlightColor;

  Workout({
    required this.id,
    required this.title,
    required this.duration,
    required this.workoutType,
    required this.highlightColor,
  });
}
