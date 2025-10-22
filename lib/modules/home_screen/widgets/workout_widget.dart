import 'package:test_task/modules/home_screen/app_export.dart';

class WorkoutCard extends StatelessWidget {
  final String title;
  final String duration;
  const WorkoutCard({super.key, required this.title, required this.duration});

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      sideColor: AppColors.accent,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  "December 22 - 25m - 30m",
                  size: 12,
                  color: AppColors.textSecondary,
                ),
                4.ph,
                CustomText(
                  title,
                  size: 16,
                  weight: FontWeight.bold,
                  color: AppColors.textSecondary,
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward, color: AppColors.textPrimary),
        ],
      ),
    );
  }
}
