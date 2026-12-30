import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reicons/reicons.dart';
import 'package:spendly/di.dart';
import 'package:spendly/features/user/domain/model/user_resource.dart';
import 'package:spendly/screens/settings/screens/user/cubit/user_form_cubit.dart';
import 'package:spendly/screens/settings/screens/user/form_builders/user_form_keys.dart';
import 'package:spendly/templates/form/widgets/controls/form_photo_picker/form_photo_picker.dart';
import 'package:spendly/templates/form/widgets/controls/form_text_field.dart';
import 'package:spendly/templates/form/widgets/controls/phone_number_field/form_phone_number_field.dart';
import 'package:spendly/templates/form/widgets/layout/form_sliver_gap.dart';
import 'package:spendly/templates/form/widgets/template/form_page.dart';
import 'package:spendly/templates/form/widgets/template/form_scaffold.dart';
import 'package:spendly/templates/layout/widget/expanded_row.dart';

typedef _K = UserFormKeys;

@RoutePage()
class UserPage extends StatelessWidget implements AutoRouteWrapper {
  const new({this.resource, super.key});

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
    return FormPage<UserFormCubit>(
      child: FormScaffold(
        title: 'Edit profile',
        slivers: [
          FormPhotoPicker(
            formControlName: _K.photo,
            placeholder: const Icon(ReiconFilledIcons.user),
          ),
          const FormSliverGap(32),
          ExpandedRow(
            wrapToSliver: true,
            spacing: 20,
            children: [
              FormTextField(
                formControlName: _K.firstName,
                label: 'First name',
                placeholder: 'placeholder',
                wrapToSliver: false,
              ),
              FormTextField(
                formControlName: _K.lastName,
                label: 'Last name',
                placeholder: 'placeholder',
                wrapToSliver: false,
              ),
            ],
          ),
          const FormSliverGap(),
          FormTextField<String>(
            formControlName: _K.email,
            label: 'Email',
            placeholder: 'placeholder',
          ),
          const FormSliverGap(),
          FormPhoneNumberField(
            formControlName: _K.phoneNumer,
            label: 'Phone number',
            placeholder: 'placeholder',
          ),
        ],
      ),
    );
  }
}
