import 'package:auto_route/auto_route.dart';
import 'package:injectable/injectable.dart';
import 'package:spendly/app/guards/auth_guard.dart';
import 'package:spendly/app/router/app_router.gr.dart';
import 'package:spendly/screens/auth/routing/auth_routes.dart';

@singleton
@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  AppRouter({required this.authGuard});

  final AuthGuard authGuard;

  @override
  RouteType get defaultRouteType => const RouteType.adaptive();

  @override
  List<AutoRoute> get routes => [
    ...AuthRoutes.routes,
    AutoRoute(
      path: '/home',
      page: HomeRoute.page,
      guards: [authGuard],
      initial: true,
    ),
  ];
}
