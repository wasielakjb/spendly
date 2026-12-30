import 'package:material_ui/material_ui.dart';
import 'package:spendly/extensions/color_scheme_getters_extension.dart';

class ErrorText extends StatelessWidget {
  const ErrorText({
    required this.text,
    this.padding,
    this.style,
    this.textAlign,
    super.key,
  });

  const ErrorText.form({
    required this.text,
    this.style,
    this.textAlign,
    super.key,
  }) : padding = const EdgeInsets.only(left: 16, top: 2);

  final String text;
  final EdgeInsets? padding;
  final TextStyle? style;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: Text(
        text,
        style: style ?? TextStyle(fontSize: 12, color: context.error),
      ),
    );
  }
}
