
import 'package:test_task/modules/home_screen/app_export.dart';

class CustomCard extends StatelessWidget {
  final Widget child;
  final Color? sideColor;
  final EdgeInsets? padding; // 👈 optional padding

  const CustomCard({
    super.key,
    required this.child,
    this.sideColor,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: padding ?? const EdgeInsets.all(AppConstants.defaultPadding),
          decoration: BoxDecoration(
            color: AppColors.cardbackground,
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
            border: Border.all(color: AppColors.border),
          ),
          child: child,
        ),
        if (sideColor != null)
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: Container(
              width: 8,
              decoration: BoxDecoration(
                color: sideColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(AppConstants.borderRadius),
                  bottomLeft: Radius.circular(AppConstants.borderRadius),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
