import 'package:material_ui/material_ui.dart';

class FormSliverGap extends StatelessWidget {
  const FormSliverGap([this.gap = 20, Key? key]) : super(key: key);

  final double gap;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: SizedBox(height: gap),
    );
  }
}
