import 'package:get/get.dart';
import 'package:test_task/modules/plan_screen/app_export.dart';

class PlanCard extends StatelessWidget {
  final Workout workout;
  final DateTime originalDay; // New property to hold the day of this card

  const PlanCard({super.key, required this.workout, required this.originalDay});

  @override
  Widget build(BuildContext context) {
    final  controller = Get.put(PlanController());

    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      child: Draggable<Workout>(
        data: workout,
        feedback: Material(
          color: Colors.transparent,
          child: Opacity(opacity: 0.8, child: _buildCard()),
        ),
        childWhenDragging: Opacity(opacity: 0.3, child: _buildCard()),
        onDragStarted: () {
          // Inform the controller which workout is being dragged and from which day
          controller.startDragging(workout, originalDay);
        },
        onDragEnd: (details) {
          // Inform the controller that dragging has ended
          controller.stopDragging();
        },
        child: _buildCard(),
      ),
    );
  }

  Widget _buildCard() {
    return CustomCard(
      sideColor: AppColors.textPrimary,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: workout.highlightColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(6),
            ),
            child: CustomText(
              workout.workoutType,
              size: 14,
              weight: FontWeight.bold,
              color: workout.highlightColor,
            ),
          ),
          4.ph,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                workout.title,
                size: 12,
                color: AppColors.textPrimary,
                weight: FontWeight.w600,
              ),
              CustomText(
                workout.duration,
                size: 12,
                color: AppColors.textPrimary,
                weight: FontWeight.w600,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
