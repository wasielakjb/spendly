import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reicons/reicons.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';

class SheetHeader extends StatelessWidget {
  const SheetHeader({
    required this.title,
    super.key,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(title, style: context.titleLarge),
        ),
        IconButton(
          onPressed: context.maybePop,
          icon: const Icon(ReiconFilledIcons.x),
        ),
      ],
    );
  }
}
