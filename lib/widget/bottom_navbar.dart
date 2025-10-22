import 'package:get/get.dart';
import 'package:test_task/core/app_assets.dart';
import 'package:test_task/modules/mood_screem/view/mood_screen.dart';
import 'package:test_task/widget/app_image.dart';

import 'app_export.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (controller) {
        final screens = [
          const HomeScreen(),
          const PlanScreen(),
          const MoodScreen(),
          const ProfileScreen(),
        ];

        final icons = [
          AppAssets.homeIcon,
          AppAssets.planIcon,
          AppAssets.moodIcon,
          AppAssets.profileIcon,
        ];

        final labels = [
          AppConstants.homeLabel,
          AppConstants.planLabel,
          AppConstants.moodLabel,
          AppConstants.profileLabel,
        ];

        return Scaffold(
          body: screens[controller.currentIndex],
          bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor:Colors.black,
            selectedItemColor: Colors.white,
            unselectedItemColor: AppColors.unselected,
            showUnselectedLabels: true,
            currentIndex: controller.currentIndex,
            onTap: controller.changeTab,
            items: List.generate(icons.length, (index) {
              final isSelected = controller.currentIndex == index;
              return BottomNavigationBarItem(
                icon: AppImage(
                  path: icons[index],
                  color: isSelected ? Colors.white : AppColors.textSecondary,
                ),
                label: labels[index],
              );
            }),
          ),
        );
      },
    );
  }
}
