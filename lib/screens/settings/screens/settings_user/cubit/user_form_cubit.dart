import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:spendly/features/user/domain/model/user_resource.dart';
import 'package:spendly/features/user/domain/repository/user_repository.dart';
import 'package:spendly/screens/settings/screens/settings_user/form_builders/user_fg_factory.dart';

part 'user_form_state.dart';

class UserFormCubit extends Cubit<UserFormState> {
  UserFormCubit({
    required this.repository,
    UserResource? resource,
  }) : super(UserFormState.initial(resource)) {
    init();
  }

  final UserRepository repository;

  FormGroup? _formGroup;
  FormGroup get formGroup => _formGroup ?? FormGroup({});

  void init() {
    _formGroup = UserFormGroupFactory.create(state.resource);
    assert(_formGroup != null, 'Form has not been initialized!');
    emit(state.copyWith(initialized: true));
  }

  Future<void> submit() async {
    formGroup.markAllAsTouched();
    if (formGroup.invalid) return;
  }
}
