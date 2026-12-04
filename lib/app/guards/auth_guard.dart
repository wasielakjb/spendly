import 'package:auto_route/auto_route.dart';
import 'package:injectable/injectable.dart';
import 'package:spendly/app/router/app_router.gr.dart';
import 'package:spendly/features/auth/domain/repository/auth_repository.dart';

@singleton
class AuthGuard extends AutoRouteGuard {
  AuthGuard({required this.repository});

  final AuthRepository repository;

  @override
  Future<void> onNavigation(
    NavigationResolver resolver,
    StackRouter router,
  ) async {
    if (repository.isAuthenticated) {
      resolver.next();
      return;
    }

    resolver.next(false);
    await router.replaceAll([const AuthRoute()]);
  }
}
