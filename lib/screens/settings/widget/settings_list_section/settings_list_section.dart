import 'package:material_ui/material_ui.dart';
import 'package:spendly/extensions/color_scheme_getters_extension.dart';
import 'package:spendly/extensions/kotlin_extensions.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';
import 'package:spendly/screens/settings/widget/settings_list_section/model/settings_button.dart';

class SettingsListSection extends StatelessWidget {
  const SettingsListSection({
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
        DefaultTextStyle(
          style: context.titleMedium,
          child: title.let(Text.new) ?? const SizedBox(),
        ),
        Material(
          borderRadius: BorderRadius.circular(20),
          color: context.surfaceContainer,
          clipBehavior: Clip.hardEdge,
          child: ListView.separated(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: buttons.length,
            itemBuilder: (context, index) {
              final item = buttons[index];
              return ListTile(
                onTap: item.onTap.call(context),
                title: Text(item.title),
                leading: item.leading,
                trailing: DefaultTextStyle(
                  style: context.labelLarge,
                  child: item.trailing
                ),
              );
            },
            separatorBuilder: (_, _) => const Divider(height: 0),
          ),
        ),
      ],
    );
  }
}
