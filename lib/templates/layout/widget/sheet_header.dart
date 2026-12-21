import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reicons/reicons.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';
import 'package:spendly/variables.dart';

class SheetHeader extends StatelessWidget {
  const SheetHeader({
    required this.title,
    super.key,
  });

  final String title;

  static const double headerHeight = 60;
  static const double buttonSize = 60;
  static const double iconSize = 24;

  static const double padding = (buttonSize - iconSize) / 2;
  static const double margin = pBase - padding;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Text(
          title,
          style: context.titleLarge,
          textAlign: TextAlign.center,
        ),
        Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton(
              onPressed: context.maybePop,
              icon: const Icon(ReiconFilledIcons.x),
            ),
          ),
        ),
      ],
    );
  }
}
