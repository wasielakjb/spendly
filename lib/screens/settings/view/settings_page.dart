import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reicons/reicons.dart';
import 'package:spendly/app/cubits/locale_cubit.dart';
import 'package:spendly/app/cubits/theme_cubit.dart';
import 'package:spendly/app/localization/app_localizations.dart';
import 'package:spendly/app/router/app_router.gr.dart';
import 'package:spendly/di.dart';
import 'package:spendly/extensions/l10n_extension.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';
import 'package:spendly/features/auth/domain/repository/auth_repository.dart';
import 'package:spendly/screens/settings/widget/language_bottom_sheet.dart';
import 'package:spendly/screens/settings/widget/settings_list_section/model/settings_button.dart';
import 'package:spendly/screens/settings/widget/settings_list_section/settings_list_section.dart';
import 'package:spendly/screens/settings/widget/theme_bottom_sheet.dart';

@RoutePage()
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final authRepo = inject<AuthRepository>();
    final themeCubit = context.read<ThemeCubit>();
    final localeCubit = context.read<LocaleCubit>();

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          children: [
            Text(l10n.settingsTitle, style: context.headlineLarge),
            const SizedBox(height: 32),
            SettingsListSection(
              title: l10n.settingsAccount,
              buttons: [
                RouteSettingsButton(
                  route: const DashboardRoute(),
                  title: l10n.settingsPersonalInformation,
                  icon: ReiconIcons.user4,
                ),
                RouteSettingsButton(
                  route: const DashboardRoute(),
                  title: l10n.settingsChangePassword,
                  icon: ReiconIcons.lock,
                ),
                RegularSettingsButton(
                  onPressed: () {},
                  title: l10n.settingsBiometricLogin,
                  icon: ReiconIcons.fingerprint,
                  customTrailing: Switch(
                    padding: EdgeInsets.zero,
                    value: true,
                    onChanged: (value) {},
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            SettingsListSection(
              title: l10n.settingsFinances,
              buttons: [
                RouteSettingsButton(
                  route: const DashboardRoute(),
                  title: l10n.settingsDefaultCurrency,
                  icon: ReiconIcons.dollar,
                  value: 'value',
                ),
                RouteSettingsButton(
                  route: const DashboardRoute(),
                  title: l10n.settingsTransactionCategories,
                  icon: ReiconIcons.category,
                ),
                RouteSettingsButton(
                  route: const DashboardRoute(),
                  title: l10n.settingsSavingsGoals,
                  icon: ReiconIcons.sackDollar,
                ),
              ],
            ),
            const SizedBox(height: 24),
            SettingsListSection(
              title: l10n.settingsAppSettings,
              buttons: [
                RegularSettingsButton(
                  onPressed: () => LanguageBottomSheet.show(context),
                  title: l10n.settingsLanguage,
                  icon: ReiconIcons.globe,
                  value: localeCubit.state.label(l10n),
                ),
                RegularSettingsButton(
                  onPressed: () => ThemeBottomSheet.show(context),
                  title: l10n.settingsAppearance,
                  icon: ReiconIcons.darkLight,
                  value: themeCubit.state.label(l10n),
                ),
              ],
            ),
            const SizedBox(height: 24),
            SettingsListSection(
              buttons: [
                RegularSettingsButton(
                  onPressed: authRepo.logout,
                  title: l10n.settingsLogOut,
                  icon: ReiconIcons.logout4,
                  customTrailing: const SizedBox(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

extension on ThemeMode {
  String label(AppLocalizations l10n) => switch (this) {
    ThemeMode.system => l10n.settingsThemeSystem,
    ThemeMode.light => l10n.settingsthemeLight,
    ThemeMode.dark => l10n.settingsthemeDark,
  };
}

extension LocaleLocalization on Locale {
  String label(AppLocalizations l10n) => switch (languageCode) {
    'pl' => l10n.settingsLanguagePolish,
    'en' => l10n.settingsLanguageEnglish,
    _ => languageCode,
  };
}
