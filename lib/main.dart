
import 'package:get/get.dart';
import 'package:test_task/widget/bottom_navbar.dart';

import 'widget/app_export.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fitness Dashboard',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.primary,
        colorScheme: const ColorScheme.dark(primary: AppColors.secondary),
        textTheme: TextTheme(bodyMedium: AppTextStyles.bold12),
      ),
      home: GetBuilder<HomeController>(
        init: HomeController(),
        builder: (_) => const BottomNavBar(),
      ),
    );
  }
}
