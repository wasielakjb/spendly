import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spendly/di.dart';
import 'package:spendly/screens/settings/cubit/settings_cubit.dart';

@RoutePage()
class SettingsWrapperPage extends StatelessWidget implements AutoRouteWrapper {
  const SettingsWrapperPage({super.key});

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (context) => SettingsCubit(
        authRepository: inject(),
        userRepository: inject(),
      ),
      lazy: false,
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return const AutoRouter();
  }
}
