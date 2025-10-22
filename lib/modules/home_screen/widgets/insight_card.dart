import 'package:test_task/modules/home_screen/app_export.dart';

enum InsightType { calories, weight, hydration }

class InsightCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final InsightType type;
  final int? goal;
  final int? loggedAmount;
  final int? lastActionAmount;
  const InsightCard({
    super.key,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.type,
    this.goal,
    this.loggedAmount,
    this.lastActionAmount,
  });
  @override
  Widget build(BuildContext context) {
    final hydrationHighlight =
        (type == InsightType.hydration && (lastActionAmount ?? 0) > 0);
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        border: Border.all(color: AppColors.border),
      ),
      child: Stack(
        children: [
        
          if (hydrationHighlight)
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(
                    0xFF20B2AA,
                  ), // Teal color matching the image
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(AppConstants.borderRadius),
                    bottomRight: Radius.circular(AppConstants.borderRadius),
                  ),
                ),
              ),
            ),
          // Content
          Padding(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _buildInsightContent()),
                if (hydrationHighlight)
                  Align(
                    alignment: Alignment.center,
                    child: CustomText(
                      "$lastActionAmount ml added to water log",
                      size: 12,
                      color: Colors.white,
                      weight: FontWeight.w500,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInsightContent() {
    switch (type) {
      case InsightType.calories:
        final currentCalories = int.tryParse(value) ?? 0;
        final totalGoal = goal ?? 0;
        final progress = totalGoal > 0
            ? (currentCalories / totalGoal).clamp(0.0, 1.0)
            : 0.0;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                CustomText(
                  value,
                  size: 32,
                  weight: FontWeight.bold,
                  color: Colors.white,
                ),
                4.pw,
                const CustomText(
                  "Calories",
                  size: 14,
                  color: AppColors.textSecondary,
                ),
              ],
            ),
            4.ph,
            CustomText(subtitle, size: 12, color: AppColors.textSecondary),
            30.ph,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const CustomText("0", size: 10, color: AppColors.textSecondary),
                CustomText(
                  "$totalGoal",
                  size: 10,
                  color: AppColors.textSecondary,
                ),
              ],
            ),
            Stack(
              children: [
                Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: AppColors.unselected,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                FractionallySizedBox(
                  widthFactor: progress,
                  child: Container(
                    height: 6,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppColors.accent, AppColors.success],
                      ),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      case InsightType.weight:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                CustomText(
                  value,
                  size: 32,
                  weight: FontWeight.bold,
                  color: Colors.white,
                ),
                4.pw,
                const CustomText(
                  "kg",
                  size: 14,
                  color: AppColors.textSecondary,
                ),
              ],
            ),
            4.ph,
            Row(
              children: [
                const Icon(
                  Icons.arrow_circle_up_rounded,
                  color: AppColors.success,
                  size: 16,
                ),
                4.pw,
                CustomText(subtitle, size: 12, color: AppColors.textSecondary),
              ],
            ),
            30.ph,
            CustomText(
              "Weight",
              size: 18,
              weight: FontWeight.bold,
              color: Colors.white,
            ),
          ],
        );
      case InsightType.hydration:
        final currentLogged = loggedAmount ?? 0;
        final totalGoal = goal ?? 0;
        final hydrationPercentage = totalGoal > 0
            ? (currentLogged / totalGoal * 100).toInt()
            : 0;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left section
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    "$hydrationPercentage%",
                    size: 36,
                    weight: FontWeight.bold,
                    color: AppColors.accent,
                  ),
                  30.ph,
                  CustomText(title, size: 14, color: AppColors.textSecondary),
                  CustomText(
                    "Log Now",
                    size: 16,
                    weight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ],
              ),
            ),
           
          ],
        );
      }
  }
}
