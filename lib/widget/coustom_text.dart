import 'app_export.dart';

class CustomText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? align;
  final Color? color;
  final double? size;
  final FontWeight? weight;

  const CustomText(
    this.text, {
    super.key,
    this.style,
    this.align,
    this.color,
    this.size,
    this.weight,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align ?? TextAlign.start,
      style: (style ?? AppTextStyles.bold12).copyWith(
        color: color ?? Colors.black,
        fontSize: size ?? 12,
        fontWeight: weight ?? FontWeight.w700,
      ),
    );
  }
}
