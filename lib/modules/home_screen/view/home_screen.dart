import 'package:get/get.dart';
import 'package:test_task/modules/home_screen/app_export.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            10.ph,
            HomeAppBar(controller: controller),
            20.ph,
            HomeDateSection(controller: controller),
            10.ph,
            const HomeBottomIndicator(),
            20.ph,

            // 🌤 Workout title + time icon
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  AppConstants.workouts,
                  size: 18,
                  color: AppColors.textPrimary,
                ),
                GetBuilder<HomeController>(
                  builder: (c) {
                    return Row(
                      children: [
                        Icon(
                          c.isDayTime
                              ? Icons.wb_sunny_rounded
                              : Icons.nights_stay_rounded,
                          color: c.isDayTime ? Colors.white : Colors.blueGrey,
                          size: 28,
                        ),
                        6.pw,
                        CustomText(
                          "9°",
                          size: 18,
                          color: AppColors.textPrimary,
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),

            8.ph,
            WorkoutCard(
              title: controller.homeData.workoutTitle,
              duration: controller.homeData.workoutDuration,
            ),

            20.ph,
            CustomText(controller.homeData.insightsTitle, size: 18),
            10.ph,

            IntrinsicHeight(
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 160,
                      child: InsightCard(
                        title: controller.homeData.caloriesTitle,
                        value: controller.homeData.caloriesValue,
                        subtitle: controller.homeData.caloriesSubtitle,
                        type: InsightType.calories,
                        goal: controller.homeData.caloriesGoal,
                      ),
                    ),
                  ),
                  10.pw,
                  Expanded(
                    child: SizedBox(
                      height: 160,
                      child: InsightCard(
                        title: controller.homeData.weightTitle,
                        value: controller.homeData.weightValue,
                        subtitle: controller.homeData.weightSubtitle,
                        type: InsightType.weight,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            20.ph,
          
            SizedBox(
              height: 220, 
              child: InsightCard(
                title: controller.homeData.hydrationTitle,
                value: controller
                    .homeData
                    .hydrationValue, 
                subtitle: controller.homeData.hydrationSubtitle, 
                type: InsightType.hydration,
                goal: controller.homeData.hydrationGoal,
                loggedAmount: controller.homeData.hydrationLogged,
                lastActionAmount: controller.homeData.lastHydrationAmount,
              ),
            ),
            20.ph,
            const HomeBottomIndicator(),
          ],
        ),
      ),
    );
  }
}
