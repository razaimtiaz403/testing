import 'package:get/get.dart';
import 'package:test_task/modules/home_screen/app_export.dart';

class HomeDateSection extends StatelessWidget {
  final HomeController controller;
  const HomeDateSection({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (ctrl) {
        final startOfWeek = ctrl.selectedDate.subtract(
          Duration(days: ctrl.selectedDate.weekday - 1),
        );
        final currentWeekDays = List.generate(
          7,
          (i) => startOfWeek.add(Duration(days: i)),
        );

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              "Today, ${_formatDate(ctrl.selectedDate)}",
              color: AppColors.textPrimary,
              size: 16,
              weight: FontWeight.w600,
            ),
            16.ph,
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: currentWeekDays.map((date) {
                  final isSelected = _isSameDay(date, ctrl.selectedDate);
                  final dayLabel = [
                    "M",
                    "T",
                    "W",
                    "T",
                    "F",
                    "Sat",
                    "S",
                  ][date.weekday - 1];
                  return GestureDetector(
                    onTap: () => ctrl.selectDate(date),
                    child: Column(
                      children: [
                        CustomText(
                          dayLabel,
                          color: AppColors.textSecondary,
                          size: 14,
                          weight: FontWeight.w500,
                        ),
                        8.ph,
                        Container(
                          height: 36,
                          width: 36,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.card,
                            border: isSelected
                                ? Border.all(color: AppColors.success, width: 2)
                                : null,
                          ),
                          child: CustomText(
                            "${date.day}",
                            color: isSelected
                                ? AppColors.textPrimary
                                : AppColors.textSecondary,
                            weight: FontWeight.w600,
                          ),
                        ),
                        4.ph,
                        if (isSelected)
                          Container(
                            height: 5,
                            width: 5,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.success,
                            ),
                          ),
                      ],
                    ).padSymmetric(h: 8),
                  );
                }).toList(),
              ),
            ),
          ],
        );
      },
    );
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.day == b.day && a.month == b.month && a.year == b.year;

  String _formatDate(DateTime date) {
    const months = [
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
    ];
    return "${date.day} ${months[date.month - 1]} ${date.year}";
  }
}
