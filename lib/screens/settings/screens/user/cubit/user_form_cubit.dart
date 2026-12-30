import 'package:material_ui/material_ui.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:spendly/core/domain/request/form_request.dart';
import 'package:spendly/extensions/reactive_form_extension.dart';
import 'package:spendly/features/user/domain/model/user_resource.dart';
import 'package:spendly/features/user/domain/repository/user_repository.dart';
import 'package:spendly/features/user/domain/request/user_request.dart';
import 'package:spendly/screens/settings/screens/user/form_builders/user_fg_factory.dart';
import 'package:spendly/screens/settings/screens/user/form_builders/user_form_keys.dart';
import 'package:spendly/templates/form/cubit/form_cubit.dart';

typedef _K = UserFormKeys;

class UserFormCubit extends FormCubit<UserResource> {
  new({
    required this.repository,
    UserResource? resource,
  }) : super(FormCubitState(resource));

  @protected
  final UserRepository repository;

  @override
  FormGroup buildForm() => UserFormGroupFactory.create(state.resource);

  @override
  FormRequest mapBeforeSubmit() => UserRequest(
    firstName: formGroup.controlVal<String>(_K.firstName)!,
    lastName: formGroup.controlVal<String>(_K.lastName)!,
    email: formGroup.controlVal<String>(_K.email)!,
    phoneNumer: formGroup.controlVal<String>(_K.phoneNumer),
    photo: formGroup.controlVal<String>(_K.photo),
    currency: state.resource!.currency.code,
  );

  @override
  Future<void> sendForm(UserRequest request) {
    return repository.update(state.resource!.id, request);
  }
}
