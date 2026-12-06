import 'package:auto_route/auto_route.dart';
import 'package:injectable/injectable.dart';
import 'package:spendly/app/router/app_router.gr.dart';

@singleton
class AuthRoutes {
  List<AutoRoute> get routes => [
    CustomRoute<void>(
      path: '/auth',
      page: AuthRoute.page,
      transitionsBuilder: TransitionsBuilders.noTransition,
    ),
    AutoRoute(
      path: '/login',
      page: LoginRoute.page,
    ),
    AutoRoute(
      path: '/forgot-password',
      page: ForgotPasswordRoute.page,
    ),
    AutoRoute(
      path: '/register',
      page: RegisterRoute.page,
    ),
  ];
}
