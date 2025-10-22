import 'package:test_task/modules/mood_screem/app_export.dart';
class MoodScreen extends StatelessWidget {
  const MoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final MoodSelectorController c = Get.put(MoodSelectorController());

    return Stack(
      children: [
        // --- Soft Shadow / Highlight Behind Header ---
        Align(
          alignment: Alignment.topCenter,
          child: Container(
            width: MediaQuery.of(context).size.width * 1.5, // wider than screen
            height: 200, // total height of the bubble
            decoration: BoxDecoration(
              gradient: RadialGradient(
                colors: [
                  // ignore: deprecated_member_use
                  AppColors.accent.withOpacity(0.8), // stronger in center
                  // ignore: deprecated_member_use
                  AppColors.accent.withOpacity(0.1), // fade out
                ],
                radius: 0.8,
                center: const Alignment(0, -0.5), // shift slightly up
              ),
              borderRadius: BorderRadius.circular(
                200,
              ), // big circle for soft edges
              boxShadow: [
                BoxShadow(
                  // ignore: deprecated_member_use
                  color: AppColors.accent.withOpacity(0.3),
                  blurRadius: 80,
                  spreadRadius: 30,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            transform: Matrix4.translationValues(
              0,
              -60, // move up slightly
              0,
            ),
          ),
        ),

   
        Column(
          children: [
            30.ph, 
            Align(
              alignment: Alignment.centerLeft,
              child: const CustomText(
                AppConstants.moodTitle, 
                size: 28,
                weight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ).padHorizontal, 
            16.ph, 
            
            _buildHeaderText(),
            24.ph, 
            Expanded(child: Center(child: _buildMoodSelector(c))),
           
            GetBuilder<MoodSelectorController>(
              builder: (_) => CustomText(
                c.selectedMood.name,
                size: 24,
                weight: FontWeight.bold,
                color: c.selectedMood.color,
              ),
            ).padBottom, // Using PaddingExtension
            24.ph, // Using SpacingExtension
            // Continue Button
            _buildContinueButton(),
          ],
        ),
      ],
    );
  }

  Widget _buildHeaderText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          AppConstants.startYourDay, // Using AppConstants string
          size: 14,
          color: AppColors.textSecondary,
        ),
        8.ph, // Using SpacingExtension
        CustomText(
          AppConstants.howAreYouFeeling, // Using AppConstants string
          size: 24,
          weight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
      ],
    ).padHorizontal; 
  }

  Widget _buildMoodSelector(MoodSelectorController c) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double size =
            min(constraints.maxWidth, constraints.maxHeight) * 0.7;
        final double centerX = size / 2;
        final double centerY = size / 2;

        return GestureDetector(
          onPanUpdate: (details) {
            c.updateIndicatorPosition(details.localPosition, centerX, centerY);
          },
          child: GetBuilder<MoodSelectorController>(
            builder: (_) => Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: Size.square(size),
                  painter: CircularMoodPainter(
                    currentAngleRad: c.currentAngleRad,
                    moods: c.moods,
                  ),
                ),
                SvgPicture.asset(
                  c.selectedMood.svgAsset,
                  width: size * 0.35,
                  height: size * 0.35,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildContinueButton() {
    return Container(
      width: double.infinity,
      height: AppConstants.buttonHeight,
      margin: const EdgeInsets.all(AppConstants.defaultPadding),
      child: ElevatedButton(
        onPressed: () => Get.back(),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          ),
        ),
        child: const CustomText(
          AppConstants.continueButton, // Using AppConstants string
          size: 16,
          weight: FontWeight.bold,
          color: AppColors.primary,
        ),
      ),
    );
  }
}
