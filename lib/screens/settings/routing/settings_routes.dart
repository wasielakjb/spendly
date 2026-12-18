import 'package:auto_route/auto_route.dart';
import 'package:injectable/injectable.dart';
import 'package:spendly/app/guards/auth_guard.dart';
import 'package:spendly/app/router/app_router.gr.dart';

@singleton
class SettingsRoutes {
  const SettingsRoutes(this.authGuard);

  final AuthGuard authGuard;

  List<AutoRoute> get routes => [
    CustomRoute<void>(
      path: '/settings',
      page: SettingsWrapperRoute.page,
      guards: [authGuard],
      transitionsBuilder: TransitionsBuilders.noTransition,
      children: [
        AutoRoute(
          path: '',
          page: SettingsRoute.page,
          initial: true,
        ),
        AutoRoute(
          path: 'account',
          page: SettingsAccountRoute.page,
        ),
        AutoRoute(
          path: 'change-password',
          page: SettingsChangePasswordRoute.page,
        ),
        AutoRoute(
          path: 'currency',
          page: SettingsCurrencyRoute.page,
        ),
        AutoRoute(
          path: 'savings-goals',
          page: SettingsSavingsGoalsRoute.page,
        ),
        AutoRoute(
          path: 'transaction-categories',
          page: SettingsTransactionCategoriesRoute.page,
        ),
      ],
    ),
  ];
}
