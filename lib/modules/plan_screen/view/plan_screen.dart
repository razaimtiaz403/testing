import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:test_task/modules/plan_screen/app_export.dart';

class PlanScreen extends StatelessWidget {
  const PlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final PlanController controller = Get.put(PlanController());

    return GetBuilder<PlanController>(
      builder: (_) {
        return Column(
          children: [
            _buildAppBar(),
            _buildWeekHeader(controller),
            Expanded(child: _buildCalendarList(controller)),
                  _buildWeekHeader(controller),
          ],
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.primary,
      elevation: 0,
      title: CustomText(
        AppConstants.trainingCalendar,
        size: 18,
        weight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: AppConstants.defaultPadding),
          child: CustomText(
            AppConstants.save,
            size: 16,
            weight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildWeekHeader(PlanController controller) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.defaultPadding,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: AppColors.cardbackground,
        border: Border(bottom: BorderSide(color: AppColors.border, width: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            "${AppConstants.week} ${controller.currentWeekInMonth}/${controller.totalWeeksInCurrentMonth}",
            size: 16,
            weight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
          4.ph,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                controller.currentWeekRange,
                size: 14,
                color: AppColors.textcolorlight,
              ),
              CustomText(
                AppConstants.total,
                size: 14,
                color: AppColors.textcolorlight,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarList(PlanController controller) {
    final List<DateTime> weekDays = List.generate(
      7,
      (index) => controller.displayWeekStart.add(Duration(days: index)),
    );

    return ListView.builder(
      itemCount: weekDays.length,
      itemBuilder: (context, index) {
        final day = weekDays[index];
        final workoutsForDay = controller.getWorkoutsForDate(
          day,
        ); // This now filters out the dragged workout

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.defaultPadding,
                vertical: 8,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 50,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          DateFormat('EEE').format(day),
                          size: 14,
                          color: AppColors.textSecondary,
                        ),
                        2.ph,
                        CustomText(
                          DateFormat('d').format(day),
                          size: 18,
                          weight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ],
                    ),
                  ),
                  8.pw,
                  Expanded(
                    child: DragTarget<Workout>(
                      // ignore: deprecated_member_use
                      onWillAccept: (_) => true,
                      // ignore: deprecated_member_use
                      onAccept: (receivedWorkout) {
                        controller.moveWorkoutToDay(receivedWorkout, day);
                      },
                      builder: (context, candidateData, rejectedData) {
                        // Check if a workout is being dragged over this DragTarget
                        final bool isDraggingOver = candidateData.isNotEmpty;
                        final bool hasWorkouts = workoutsForDay.isNotEmpty;

                        // Calculate minimum height for the DragTarget
                        // You can adjust this value as needed, e.g., based on card height
                        double minTargetHeight = 60.0;
                        if (hasWorkouts) {
                          // If there are workouts, the column will determine its height
                          // No need for a fixed minimum height if content exists
                          minTargetHeight = 0.0;
                        }

                        return Container(
                          // Ensure a minimum height for the drop target, even if empty
                          constraints: BoxConstraints(
                            minHeight: minTargetHeight,
                          ),
                          decoration: isDraggingOver && !hasWorkouts
                              ? BoxDecoration(
                                  border: Border.all(
                                    color: AppColors.accent, // Highlight color
                                    width: 2,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                )
                              : null, // No special decoration if not dragging over an empty target
                          child: Column(
                            children: [
                              ...workoutsForDay
                                  .map(
                                    (workout) => PlanCard(
                                      workout: workout,
                                      originalDay: day,
                                    ),
                                  )
                                  .toList(),
                              if (isDraggingOver &&
                                  !hasWorkouts) // Only show drop hint if dragging over AND empty
                                Center(
                                  child: CustomText(
                                    AppConstants.dropWorkoutHere,
                                    size: 12,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            const Divider(
              color: AppColors.divderColor,
              thickness: 1.5,
              height: 1,
            ),
          ],
        );
      },
    );
  }
}


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CustomText("Profile Screen", size: 18));
  }
}
