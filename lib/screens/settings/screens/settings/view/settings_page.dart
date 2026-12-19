import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reicons/reicons.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:spendly/app/cubits/locale_cubit.dart';
import 'package:spendly/app/cubits/theme_cubit.dart';
import 'package:spendly/app/localization/app_localizations.dart';
import 'package:spendly/app/router/app_router.gr.dart';
import 'package:spendly/extensions/l10n_extension.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';
import 'package:spendly/screens/settings/cubit/settings_cubit.dart';
import 'package:spendly/screens/settings/screens/settings/widgets/language_bottom_sheet.dart';
import 'package:spendly/screens/settings/screens/settings/widgets/settings_button_group/models/settings_button.dart';
import 'package:spendly/screens/settings/screens/settings/widgets/settings_button_group/settings_button_group.dart';
import 'package:spendly/screens/settings/screens/settings/widgets/theme_bottom_sheet.dart';
import 'package:spendly/templates/form/layout/form_sliver_gap.dart';

@RoutePage()
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<SettingsCubit>();

    return Scaffold(
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) => Skeletonizer(
          enabled: state.pending,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: CustomScrollView(
              slivers: [
                SliverSafeArea(
                  bottom: false,
                  sliver: SliverToBoxAdapter(
                    child: Text(
                      l10n.settingsTitle,
                      style: context.headlineLarge,
                    ),
                  ),
                ),
                const FormSliverGap(48),
                SettingsButtonGroup(
                  title: l10n.settingsAccount,
                  buttons: [
                    RouteSettingsButton(
                      route: SettingsAccountRoute(resource: state.user),
                      title: l10n.settingsPersonalInformation,
                      icon: ReiconIcons.user4,
                    ),
                    RouteSettingsButton(
                      route: const SettingsChangePasswordRoute(),
                      title: l10n.settingsChangePassword,
                      icon: ReiconIcons.lock,
                    ),
                    SwitchSettingsButton(
                      title: l10n.settingsBiometricLogin,
                      icon: ReiconIcons.fingerprint,
                      onChanged: (value) {},
                      value: true,
                    ),
                  ],
                ),
                const FormSliverGap(32),
                SettingsButtonGroup(
                  title: l10n.settingsFinances,
                  buttons: [
                    RouteSettingsButton(
                      route: const SettingsCurrencyRoute(),
                      title: l10n.settingsDefaultCurrency,
                      icon: ReiconIcons.dollar,
                      value: state.user?.currency.code,
                    ),
                    RouteSettingsButton(
                      route: const SettingsTransactionCategoriesRoute(),
                      title: l10n.settingsTransactionCategories,
                      icon: ReiconIcons.category,
                    ),
                    RouteSettingsButton(
                      route: const SettingsSavingsGoalsRoute(),
                      title: l10n.settingsSavingsGoals,
                      icon: ReiconIcons.sackDollar,
                    ),
                  ],
                ),
                const FormSliverGap(32),
                SettingsButtonGroup(
                  title: l10n.settingsFinances,
                  buttons: [
                    RegularSettingsButton(
                      onPressed: () => LanguageBottomSheet.show(context),
                      title: l10n.settingsLanguage,
                      icon: ReiconIcons.globe,
                      value: context.select<LocaleCubit, String>(
                        (cubit) => cubit.state.label(l10n),
                      ),
                    ),
                    RegularSettingsButton(
                      onPressed: () => ThemeBottomSheet.show(context),
                      title: l10n.settingsAppearance,
                      icon: ReiconIcons.darkLight,
                      value: context.select<ThemeCubit, String>(
                        (cubit) => cubit.state.label(l10n),
                      ),
                    ),
                  ],
                ),
                const FormSliverGap(32),
                SliverSafeArea(
                  top: false,
                  sliver: SettingsButtonGroup(
                    buttons: [
                      RegularSettingsButton(
                        onPressed: cubit.logout,
                        title: l10n.settingsLogOut,
                        icon: ReiconIcons.logout4,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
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
