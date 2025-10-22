
import 'package:get/get.dart';
import 'package:test_task/modules/home_screen/app_export.dart';


class CalendarBottomSheet {
  static void show(BuildContext context, HomeController controller) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => GetBuilder<HomeController>(
        builder: (ctrl) => Container(
          decoration: const BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const HomeBottomIndicator().paddingSymmetric(vertical: 10),
              Padding(
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                child: _CalendarGrid(controller: ctrl),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CalendarGrid extends StatelessWidget {
  final HomeController controller;
  const _CalendarGrid({required this.controller});

  @override
  Widget build(BuildContext context) {
    final now = controller.selectedDate;
    final firstDay = DateTime(now.year, now.month, 1);
    final daysInMonth = DateTime(now.year, now.month + 1, 0).day;
    final offset = firstDay.weekday - 1;

    return Column(
      children: [
        _monthHeader(),
        10.ph,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: ["MON", "TUE", "WED", "THU", "FRI", "SAT", "SUN"]
              .map(
                (d) => CustomText(d, color: AppColors.textSecondary, size: 12),
              )
              .toList(),
        ),
        20.ph,
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
          ),
          itemCount: daysInMonth + offset,
          itemBuilder: (_, i) {
            if (i < offset) return const SizedBox.shrink();
            final day = i - offset + 1;
            final date = DateTime(now.year, now.month, day);
            final isSelected = _isSameDay(date, controller.selectedDate);

            return GestureDetector(
              onTap: () {
                controller.selectDate(date);
                Get.back();
              },
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? AppColors.success : AppColors.card,
                ),
                child: CustomText(
                  "$day",
                  color: isSelected
                      ? AppColors.textPrimary
                      : AppColors.textSecondary,
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _monthHeader() => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      IconButton(
        icon: const Icon(Icons.arrow_back_ios, size: 16),
        onPressed: () => controller.selectDate(
          DateTime(
            controller.selectedDate.year,
            controller.selectedDate.month - 1,
            1,
          ),
        ),
      ),
      CustomText(
        "${_monthName(controller.selectedDate.month)} ${controller.selectedDate.year}",
        size: 16,
        weight: FontWeight.w600,
      ),
      IconButton(
        icon: const Icon(Icons.arrow_forward_ios, size: 16),
        onPressed: () => controller.selectDate(
          DateTime(
            controller.selectedDate.year,
            controller.selectedDate.month + 1,
            1,
          ),
        ),
      ),
    ],
  );

  String _monthName(int m) => [
    "",
    "Jan",
    "Feb",
    "Mar",
    "Apr",
    "May",
    "Jun",
    "Jul",
    "Aug",
    "Sep",
    "Oct",
    "Nov",
    "Dec",
  ][m];
  bool _isSameDay(DateTime a, DateTime b) =>
      a.day == b.day && a.month == b.month && a.year == b.year;
}
