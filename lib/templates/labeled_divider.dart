import 'package:material_ui/material_ui.dart';
import 'package:spendly/extensions/color_scheme_getters_extension.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';

class LabeledDivider extends StatelessWidget {
  const LabeledDivider(
    this.label, {
    this.spacing = 20,
    this.color,
    super.key,
  });

  final String label;
  final double spacing;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: spacing,
      children: [
        const Expanded(
          child: Divider(indent: 48),
        ),
        Text(
          label,
          style: context.labelLarge.copyWith(color: color ?? context.outline),
        ),
        const Expanded(
          child: Divider(endIndent: 48),
        ),
      ],
    );
  }
}
