import 'package:test_task/modules/home_screen/app_export.dart';

class HomeBottomIndicator extends StatelessWidget {
  const HomeBottomIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 4,
        width: 40,
        decoration: BoxDecoration(
          color: AppColors.unselected,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}
