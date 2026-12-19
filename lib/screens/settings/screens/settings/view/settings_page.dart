import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reicons/reicons.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:spendly/app/cubits/locale_cubit.dart';
import 'package:spendly/app/cubits/theme_cubit.dart';
import 'package:spendly/app/router/app_router.gr.dart';
import 'package:spendly/core/misc/spendly_mocks.dart';
import 'package:spendly/extensions/color_scheme_getters_extension.dart';
import 'package:spendly/extensions/l10n_extension.dart';
import 'package:spendly/extensions/locale_extension.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';
import 'package:spendly/extensions/theme_mode_extension.dart';
import 'package:spendly/screens/settings/cubit/settings_cubit.dart';
import 'package:spendly/screens/settings/screens/settings/widgets/auth_user_info_wgt.dart';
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
                SliverAppBar(
                  title: Text(l10n.settingsTitle),
                  titleTextStyle: context.headlineSmall,
                  centerTitle: false,
                ),
                const FormSliverGap(),
                SliverToBoxAdapter(
                  child: AuthUserInfoWidget(
                    user: state.user ?? SpendlyMocks.userResource,
                  ),
                ),
                const FormSliverGap(32),
                SliverToBoxAdapter(
                  child: SettingsButtonGroup(
                    title: l10n.settingsAccount,
                    buttons: [
                      RouteSettingsButton(
                        route: SettingsAccountRoute(resource: state.user),
                        title: l10n.settingsPersonalInformation,
                        icon: ReiconIcons.user4,
                      ),
                      SwitchSettingsButton(
                        title: l10n.settingsBiometricLogin,
                        icon: ReiconIcons.fingerprint,
                        onChanged: (value) {},
                        value: true,
                      ),
                      RegularSettingsButton(
                        title: l10n.settingsChangePassword,
                        icon: ReiconIcons.lock,
                      ),
                    ],
                  ),
                ),
                const FormSliverGap(32),
                SliverToBoxAdapter(
                  child: SettingsButtonGroup(
                    title: l10n.settingsPreferences,
                    buttons: [
                      RegularSettingsButton(
                        onPressed: () => ThemeBottomSheet.show(context),
                        title: context.l10n.settingsAppearance,
                        icon: ReiconIcons.moon,
                        value: context.select<ThemeCubit, String>(
                          (cubit) => cubit.state.label(l10n),
                        ),
                      ),
                      RegularSettingsButton(
                        onPressed: () => LanguageBottomSheet.show(context),
                        title: context.l10n.settingsLanguage,
                        icon: ReiconIcons.language,
                        value: context.select<LocaleCubit, String>(
                          (cubit) => cubit.state.label(l10n),
                        ),
                      ),
                      RouteSettingsButton(
                        route: const SettingsCurrencyRoute(),
                        title: l10n.settingsCurrency,
                        icon: ReiconIcons.dollar,
                        value: state.user?.currency.code,
                      ),
                      RouteSettingsButton(
                        route: const SettingsTransactionCategoriesRoute(),
                        title: context.l10n.settingsTransactionCategories,
                        icon: ReiconIcons.category,
                      ),
                    ],
                  ),
                ),
                const FormSliverGap(32),
                SliverToBoxAdapter(
                  child: SettingsButtonGroup(
                    title: l10n.settingsSupport,
                    buttons: [
                      RegularSettingsButton(
                        title: l10n.settingsHelpCenter,
                        icon: ReiconIcons.helpCircle,
                      ),
                      RegularSettingsButton(
                        title: l10n.settingsContactSupport,
                        icon: ReiconIcons.message,
                      ),
                      RegularSettingsButton(
                        title: l10n.settingsAbout,
                        icon: ReiconIcons.infoCircle,
                      ),
                    ],
                  ),
                ),
                const FormSliverGap(32),
                SliverToBoxAdapter(
                  child: SettingsButtonGroup(
                    buttons: [
                      RegularSettingsButton(
                        onPressed: cubit.logout,
                        title: context.l10n.settingsLogOut,
                        icon: ReiconIcons.logout4,
                      ),
                    ],
                  ),
                ),
                SliverSafeArea(
                  sliver: SliverToBoxAdapter(
                    child: Center(
                      child: Text(
                        l10n.settingsVersion, // 'Version 2.4.1',
                        style: context.labelLarge.copyWith(
                          color: context.outline,
                        ),
                      ),
                    ),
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
