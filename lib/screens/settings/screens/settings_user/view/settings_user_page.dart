import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:spendly/di.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';
import 'package:spendly/features/user/domain/model/user_resource.dart';
import 'package:spendly/screens/settings/screens/settings_user/cubit/user_form_cubit.dart';
import 'package:spendly/screens/settings/screens/settings_user/form_builders/user_form_keys.dart';
import 'package:spendly/templates/form/layout/form_sliver_gap.dart';
import 'package:spendly/templates/form/widgets/form_text_field.dart';
import 'package:spendly/templates/form/widgets/form_validation_messages.dart';
import 'package:spendly/templates/form/widgets/phone_number_field/form_phone_number_field.dart';
import 'package:spendly/templates/layout/widget/expanded_row.dart';
import 'package:spendly/variables.dart';

typedef _K = UserFormKeys;

@RoutePage()
class SettingsUserPage extends StatelessWidget implements AutoRouteWrapper {
  const SettingsUserPage({
    this.resource,
    super.key,
  });

  final UserResource? resource;

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => UserFormCubit(
        repository: inject(),
        resource: resource,
      ),
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<UserFormCubit>();
    return Scaffold(
      body: BlocBuilder<UserFormCubit, UserFormState>(
        builder: (context, state) => Skeletonizer(
          enabled: state.pending,
          child: FormValidationMessages(
            child: ReactiveForm(
              formGroup: cubit.formGroup,
              child: CustomScrollView(
                slivers: [
                  SliverAppBar(
                    title: const Text('Edit profile'),
                    titleTextStyle: context.headlineSmall,
                    pinned: true,
                  ),
                  const FormSliverGap(),
                  const SliverToBoxAdapter(
                    child: CircleAvatar(radius: 64),
                  ),
                  const FormSliverGap(32),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: pHorizontal,
                      child: ExpandedRow(
                        spacing: 24,
                        children: [
                          FormTextField<String>(
                            formControlName: _K.firstName,
                            label: 'First name',
                            placeholder: 'placeholder',
                            wrapToSliver: false,
                          ),
                          FormTextField<String>(
                            formControlName: _K.lastName,
                            label: 'Last name',
                            placeholder: 'placeholder',
                            wrapToSliver: false,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const FormSliverGap(24),
                  FormTextField<String>(
                    formControlName: _K.email,
                    label: 'Email',
                    placeholder: 'placeholder',
                  ),
                  const FormSliverGap(24),
                  FormPhoneNumberField(
                    formControlName: _K.phone,
                    label: 'Phone number',
                    placeholder: 'placeholder',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
