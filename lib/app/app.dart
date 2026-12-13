import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:spendly/app/cubits/locale_cubit.dart';
import 'package:spendly/app/cubits/theme_cubit.dart';
import 'package:spendly/app/localization/app_localizations.dart';
import 'package:spendly/app/notifiers/auth_user_notifier.dart';
import 'package:spendly/app/router/app_router.dart';
import 'package:spendly/app/theme/app_theme.dart';
import 'package:spendly/di.dart';
import 'package:spendly/features/auth/domain/repository/auth_repository.dart';

class App extends StatelessWidget {
  App({super.key});

  final AppRouter _router = inject<AppRouter>();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => inject<ThemeCubit>(),
          lazy: false,
        ),
        BlocProvider(
          create: (_) => inject<LocaleCubit>(),
          lazy: false,
        ),
        ChangeNotifierProvider(
          create: (_) => AuthUserNotifier(repository: inject()),
          lazy: false,
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) => BlocBuilder<LocaleCubit, Locale>(
          builder: (context, locale) => MaterialApp.router(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: themeMode,
            locale: locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
              GlobalWidgetsLocalizations.delegate,
            ],
            routerConfig: _router.config(
              navigatorObservers: () => [AutoRouteObserver()],
              reevaluateListenable: ReevaluateListenable.stream(
                inject<AuthRepository>().userStream,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
