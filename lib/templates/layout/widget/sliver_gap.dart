import 'package:material_ui/material_ui.dart';

class SliverGap extends StatelessWidget {
  const SliverGap([this.gap = 20, Key? key]) : super(key: key);

  final double gap;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: SizedBox(height: gap),
    );
  }
}
