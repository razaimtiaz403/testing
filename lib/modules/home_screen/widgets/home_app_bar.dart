import 'package:get/get.dart';
import 'package:test_task/modules/home_screen/app_export.dart';
import 'calendar_bottom_sheet.dart';

class HomeAppBar extends StatelessWidget {
  final HomeController controller;
  const HomeAppBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (ctrl) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Icon(Icons.notifications_none, color: AppColors.textPrimary),
          GestureDetector(
            onTap: () => CalendarBottomSheet.show(context, ctrl),
            child: CustomText(
              "Week ${ctrl.currentWeekInMonth}/${ctrl.totalWeeksInMonth}",
              color: AppColors.textPrimary,
              size: 18,
              weight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 24),
        ],
      ),
    );
  }
}
