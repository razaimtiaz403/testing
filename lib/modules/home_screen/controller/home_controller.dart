import 'package:get/get.dart';
import '../app_export.dart';

class HomeController extends GetxController {
  int currentIndex = 0;
  DateTime selectedDate = DateTime.now();
  bool isCalendarOpen = false;

  bool get isDayTime {
    final hour = DateTime.now().hour;
    return hour > 6 && hour < 18;
  }

  void selectDate(DateTime date) {
    selectedDate = date;
    update();
  }

  void toggleCalendar() {
    isCalendarOpen = !isCalendarOpen;
    update();
  }

  int get currentWeekInMonth {
    final firstDayOfMonth = DateTime(selectedDate.year, selectedDate.month, 1);
    final daysSinceFirstDay = selectedDate.difference(firstDayOfMonth).inDays;
    return (daysSinceFirstDay + firstDayOfMonth.weekday - 1) ~/ 7 + 1;
  }

  int get totalWeeksInMonth {
    final firstDayOfMonth = DateTime(selectedDate.year, selectedDate.month, 1);
    final lastDayOfMonth = DateTime(
      selectedDate.year,
      selectedDate.month + 1,
      0,
    );
    final totalDays = lastDayOfMonth.difference(firstDayOfMonth).inDays + 1;
    final firstDayWeekdayAdjusted = firstDayOfMonth.weekday - 1;
    return ((totalDays + firstDayWeekdayAdjusted) / 7).ceil();
  }

  // Update HomeModel with new hydration fields
  final homeData = HomeModel(
    date: AppConstants.todayDate,
    workoutTitle: AppConstants.upperBody,
    workoutDuration: AppConstants.duration,
    insightsTitle: AppConstants.insights,
    caloriesTitle: AppConstants.calories,
    caloriesValue: "550",
    caloriesSubtitle: "1950 Remaining",
    caloriesGoal: 2500,
    weightTitle: AppConstants.weight,
    weightValue: "75",
    weightSubtitle: "+1.6kg",
    hydrationTitle: AppConstants.hydration,
    hydrationValue:
        "0", // Store as actual number for calculations, convert to "%" in UI
    hydrationSubtitle: "Log Now", // Changed to match image
    hydrationGoal: 2000, // New: 2 Liters = 2000 ml
    hydrationLogged: 0, // New: Current logged amount
    lastHydrationAmount: 500, // New: For the message "500 ml added..."
  );

  void changeTab(int index) {
    currentIndex = index;
    update();
  }
}
