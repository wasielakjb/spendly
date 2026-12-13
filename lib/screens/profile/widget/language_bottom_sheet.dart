import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reicons/reicons.dart';
import 'package:spendly/app/cubits/locale_cubit.dart';
import 'package:spendly/extensions/color_scheme_getters_extension.dart';
import 'package:spendly/extensions/l10n_extension.dart';
import 'package:spendly/templates/layout/widget/sheet_header.dart';

class LanguageBottomSheet extends StatelessWidget {
  const LanguageBottomSheet._();

  static Future<void> show(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      builder: (_) => const LanguageBottomSheet._(),
    );
  }

  static const _locales = [Locale('pl'), Locale('en')];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.watch<LocaleCubit>();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          spacing: 20,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SheetHeader(title: l10n.settingsLanguageSheetHeader),
            ListView.separated(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              itemCount: _locales.length,
              itemBuilder: (context, index) {
                final locale = _locales[index];
                final selected = locale == cubit.state;
                return Material(
                  clipBehavior: Clip.hardEdge,
                  color: selected
                      ? context.surfaceContainerHighest
                      : context.surfaceContainer,
                  borderRadius: BorderRadius.circular(12),
                  child: ListTile(
                    onTap: () async {
                      cubit.update(locale);
                      await context.maybePop();
                    },
                    title: Text(switch (locale.languageCode) {
                      'pl' => l10n.settingsLanguagePolish,
                      'en' => l10n.settingsLanguageEnglish,
                      _ => throw UnimplementedError(),
                    }),
                    leading: const Icon(ReiconIcons.language),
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
