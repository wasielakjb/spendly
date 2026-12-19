import 'package:material_ui/material_ui.dart';
import 'package:spendly/extensions/color_scheme_getters_extension.dart';
import 'package:spendly/extensions/kotlin_extensions.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';
import 'package:spendly/screens/settings/screens/settings/widgets/settings_button_group/models/settings_button.dart';

class SettingsButtonGroup extends StatelessWidget {
  const SettingsButtonGroup({
    required this.buttons,
    this.title,
    super.key,
  });

  final String? title;
  final List<SettingsButton> buttons;

  @override
  Widget build(BuildContext context) {
    assert(buttons.isNotEmpty, 'Any buttons must be provided');
    return Column(
      spacing: 16,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) Text(title!, style: context.titleSmall),
        Material(
          borderRadius: BorderRadius.circular(20),
          clipBehavior: Clip.hardEdge,
          child: ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: buttons.length,
            itemBuilder: (context, index) {
              final item = buttons[index];
              return ListTile(
                onTap: item.onTap.call(context),
                title: Text(item.title),
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: context.primaryContainer.withValues(alpha: 0.6),
                  ),
                  child: IconTheme(
                    data: IconThemeData(
                      color: context.primary,
                      size: 18,
                    ),
                    child: item.leading,
                  ),
                ),
                trailing: item.trailing.let(
                  (trailing) => DefaultTextStyle(
                    style: context.labelLarge.copyWith(color: context.outline),
                    child: IconTheme(
                      data: IconThemeData(
                        color: context.outline,
                        size: 20,
                      ),
                      child: trailing,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
