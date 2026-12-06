import 'package:auto_route/auto_route.dart';
import 'package:injectable/injectable.dart';
import 'package:spendly/app/guards/auth_guard.dart';
import 'package:spendly/app/router/app_router.gr.dart';

@singleton
class StatisticsRoutes {
  StatisticsRoutes(this.authGuard);

  final AuthGuard authGuard;

  List<AutoRoute> get routes => [
    CustomRoute<void>(
      path: '/statistics',
      page: StatisticsRoute.page,
      guards: [authGuard],
      transitionsBuilder: TransitionsBuilders.noTransition,
    ),
  ];
}
