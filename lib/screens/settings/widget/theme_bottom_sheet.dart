import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reicons/reicons.dart';
import 'package:spendly/app/cubits/theme_cubit.dart';
import 'package:spendly/extensions/color_scheme_getters_extension.dart';
import 'package:spendly/extensions/l10n_extension.dart';
import 'package:spendly/templates/layout/widget/sheet_header.dart';

class ThemeBottomSheet extends StatelessWidget {
  const ThemeBottomSheet._();

  static Future<void> show(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      builder: (_) => const ThemeBottomSheet._(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.watch<ThemeCubit>();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          spacing: 20,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SheetHeader(title: l10n.settingsThemeSheetHeader),
            ListView.separated(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              itemCount: ThemeMode.values.length,
              itemBuilder: (context, index) {
                final theme = ThemeMode.values[index];
                final selected = theme == cubit.state;
                return Material(
                  clipBehavior: Clip.hardEdge,
                  color: selected
                      ? context.surfaceContainerHighest
                      : context.surfaceContainer,
                  borderRadius: BorderRadius.circular(12),
                  child: ListTile(
                    onTap: () async {
                      cubit.update(theme);
                      await context.maybePop();
                    },
                    selected: selected,
                    title: Text(switch (theme) {
                      ThemeMode.system => context.l10n.settingsThemeSystem,
                      ThemeMode.light => context.l10n.settingsthemeLight,
                      ThemeMode.dark => context.l10n.settingsthemeDark,
                    }),
                    leading: Icon(switch (theme) {
                      ThemeMode.system => ReiconIcons.desktop,
                      ThemeMode.light => ReiconIcons.sun,
                      ThemeMode.dark => ReiconIcons.moon,
                    }),
                    trailing: Icon(
                      selected ? ReiconIcons.checkCircle : null,
                      color: context.primary,
                    ),
                    selectedColor: context.onSurface,
                  ),
                );
              },
              separatorBuilder: (_, _) => const SizedBox(height: 8),
            ),
          ],
        ),
      ),
    );
  }
}
