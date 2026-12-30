import 'package:material_ui/material_ui.dart';
import 'package:spendly/templates/form/widgets/layout/form_wrap_with_sliver.dart';

class ExpandedRow extends StatelessWidget {
  const ExpandedRow({
    required this.children,
    this.crossAxisAlignment,
    this.wrapToSliver = false,
    this.spacing,
    super.key,
  });

  final double? spacing;
  final CrossAxisAlignment? crossAxisAlignment;
  final bool wrapToSliver;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return FormWrapWithSliver(
      wrapContent: wrapToSliver,
      child: Row(
        spacing: spacing ?? 0,
        crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.start,
        children: children.map((e) => Expanded(child: e)).toList(),
      ),
    );
  }
}
