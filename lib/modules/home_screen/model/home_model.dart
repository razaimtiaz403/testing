class HomeModel {
  final String date;
  final String workoutTitle;
  final String workoutDuration;
  final String insightsTitle;
  final String caloriesTitle;
  final String caloriesValue;
  final String caloriesSubtitle;
  final String weightTitle;
  final String weightValue;
  final String weightSubtitle;
  final String hydrationTitle;
  final String hydrationValue;
  final String hydrationSubtitle;
  final int? caloriesGoal;

  // New hydration fields
  final int? hydrationGoal;
  final int? hydrationLogged;
  final int? lastHydrationAmount;

  HomeModel({
    required this.date,
    required this.workoutTitle,
    required this.workoutDuration,
    required this.insightsTitle,
    required this.caloriesTitle,
    required this.caloriesValue,
    required this.caloriesSubtitle,
    required this.weightTitle,
    required this.weightValue,
    required this.weightSubtitle,
    required this.hydrationTitle,
    required this.hydrationValue,
    required this.hydrationSubtitle,
    required this.caloriesGoal,
    required this.hydrationGoal,
    required this.hydrationLogged,
    required this.lastHydrationAmount,
  });
}
