import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:test_task/modules/home_screen/app_export.dart';
import 'package:test_task/modules/plan_screen/model/workout_model.dart';

class PlanController extends GetxController {
  DateTime _displayWeekStart = _getStartOfWeek(DateTime.now());
  DateTime get displayWeekStart => _displayWeekStart;
  DateTime get displayWeekEnd => _displayWeekStart.add(const Duration(days: 6));

  // Use a map to store workouts for each day
  final Map<DateTime, List<Workout>> _workouts = {};

  // Track the workout being dragged and its original day
  Workout? _draggingWorkout;
  DateTime? _originalWorkoutDay;

  // Add getters to expose dragging state to the UI
  Workout? get draggingWorkout => _draggingWorkout;
  DateTime? get originalWorkoutDay => _originalWorkoutDay;

  @override
  void onInit() {
    super.onInit();
    _initializeStaticWorkouts();
  }

  void _initializeStaticWorkouts() {
    final weekDays = List.generate(
      7,
      (index) => displayWeekStart.add(Duration(days: index)),
    );

    final cleanDay0 = DateTime(
      weekDays[0].year,
      weekDays[0].month,
      weekDays[0].day,
    );
    final cleanDay2 = DateTime(
      weekDays[2].year,
      weekDays[2].month,
      weekDays[2].day,
    );
    final cleanDay4 = DateTime(
      weekDays[4].year,
      weekDays[4].month,
      weekDays[4].day,
    );

    _workouts[cleanDay0] = [
      
      Workout(
        id: '3',
        title: 'Aram Workout',
        duration: '45m',
        workoutType: 'Arm Blaster',
        highlightColor: AppColors.success,
      ),
    ];

    _workouts[cleanDay2] = [
      Workout(
        id: '2',
        title: 'Leg Day',
        duration: '30m - 35m',
        workoutType: 'Leg Workout',
        highlightColor: AppColors.secondary,
      ),
    ];

    
  }

  static DateTime _getStartOfWeek(DateTime date) {
    return DateTime(
      date.year,
      date.month,
      date.day,
    ).subtract(Duration(days: date.weekday - 1));
  }

  String get currentWeekRange {
    final start = displayWeekStart;
    final end = displayWeekEnd;
    final startText = DateFormat('d').format(start);
    final endText = DateFormat('d').format(end);
    return "$startText-$endText";
  }

  int get currentWeekInMonth {
    final firstDayOfMonth = DateTime(
      displayWeekStart.year,
      displayWeekStart.month,
      1,
    );
    final difference = displayWeekStart.difference(firstDayOfMonth).inDays;
    return (difference ~/ 7) + 1;
  }

  int get totalWeeksInCurrentMonth {
    final firstDay = DateTime(displayWeekStart.year, displayWeekStart.month, 1);
    final lastDay = DateTime(
      displayWeekStart.year,
      displayWeekStart.month + 1,
      0,
    );
    return ((lastDay.day + firstDay.weekday - 1) / 7).ceil();
  }

  void goToPreviousWeek() {
    _displayWeekStart = _displayWeekStart.subtract(const Duration(days: 7));
    update();
  }

  void goToNextWeek() {
    _displayWeekStart = _displayWeekStart.add(const Duration(days: 7));
    update();
  }

  List<Workout> getWorkoutsForDate(DateTime date) {
    final cleanDate = DateTime(date.year, date.month, date.day);
    // This part correctly filters the *displayed* workouts
    if (_draggingWorkout != null && cleanDate == _originalWorkoutDay) {
      return (_workouts[cleanDate] ?? [])
          .where((w) => w.id != _draggingWorkout!.id)
          .toList();
    }
    return _workouts[cleanDate] ?? [];
  }

  void startDragging(Workout workout, DateTime originalDay) {
    _draggingWorkout = workout;
    _originalWorkoutDay = DateTime(
      originalDay.year,
      originalDay.month,
      originalDay.day,
    ); // Clean the day
    update(); // Triggers UI rebuild, making the original card disappear
  }

  void stopDragging() {
    // If dragging stopped but no drop occurred, reset _draggingWorkout,
    // and the original card will reappear due to the filtering logic in getWorkoutsForDate
    _draggingWorkout = null;
    _originalWorkoutDay = null;
    update();
  }

  void moveWorkoutToDay(Workout receivedWorkout, DateTime newDay) {
    if (_draggingWorkout != null && _originalWorkoutDay != null) {
      final cleanOriginalDay = DateTime(
        _originalWorkoutDay!.year,
        _originalWorkoutDay!.month,
        _originalWorkoutDay!.day,
      );
      final cleanNewDay = DateTime(newDay.year, newDay.month, newDay.day);

      // --- ADDED THIS SECTION ---
      // Remove from original day's list in the actual data map
      if (_workouts.containsKey(cleanOriginalDay)) {
        _workouts[cleanOriginalDay]!.removeWhere(
          (w) => w.id == receivedWorkout.id,
        );
        // If the list becomes empty, you might want to remove the key to keep the map clean
        if (_workouts[cleanOriginalDay]!.isEmpty) {
          _workouts.remove(cleanOriginalDay);
        }
      }
      // --- END ADDED SECTION ---

      // Ensure the destination list exists
      _workouts.putIfAbsent(cleanNewDay, () => []);

      // Add to new day's list
      // Check if the workout is already in the new day's list to avoid duplicates
      if (!_workouts[cleanNewDay]!.any((w) => w.id == receivedWorkout.id)) {
        _workouts[cleanNewDay]!.add(receivedWorkout);
      }
    }
    _draggingWorkout = null; // Clear dragging state
    _originalWorkoutDay = null;
    update(); // Update the UI to reflect the changes
  }
}
