import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:spendly/di.dart';
import 'package:spendly/features/user/domain/model/user_resource.dart';
import 'package:spendly/screens/settings/screens/settings_account/cubit/account_form_cubit.dart';

@RoutePage()
class SettingsAccountPage extends StatelessWidget implements AutoRouteWrapper {
  const SettingsAccountPage({
    this.resource,
    super.key,
  });

  final UserResource? resource;

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => AccountFormCubit(
        repository: inject(),
        resource: resource,
      ),
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<AccountFormCubit, AccountFormState>(
        builder: (context, state) => Skeletonizer(
          enabled: state.pending,
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: CustomScrollView(),
          ),
        ),
      ),
    );
  }
}
