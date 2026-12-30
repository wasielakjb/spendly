import 'package:flutter/widgets.dart';
import 'package:spendly/variables.dart';

class FormWrapWithSliver extends StatelessWidget {
  const new({
    required this.wrapContent,
    required this.child,
    super.key,
  });

  final bool wrapContent;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!wrapContent) return child;
    return SliverToBoxAdapter(
      child: Padding(
        padding: pHorizontal,
        child: child,
      ),
    );
  }
}
