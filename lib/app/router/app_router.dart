import 'package:auto_route/auto_route.dart';
import 'package:injectable/injectable.dart';
import 'package:spendly/di.dart';
import 'package:spendly/screens/auth/routing/auth_routes.dart';
import 'package:spendly/screens/dashboard/routing/dashboard_routes.dart';
import 'package:spendly/screens/settings/routing/settings_routes.dart';
import 'package:spendly/screens/statistics/routing/statistics_routes.dart';
import 'package:spendly/screens/wallet/routing/wallet_routes.dart';

@singleton
@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.adaptive();

  @override
  List<AutoRoute> get routes => [
    ...inject<AuthRoutes>().routes,
    ...inject<DashboardRoutes>().routes,
    ...inject<StatisticsRoutes>().routes,
    ...inject<WalletRoutes>().routes,
    ...inject<SettingsRoutes>().routes,
  ];
}
