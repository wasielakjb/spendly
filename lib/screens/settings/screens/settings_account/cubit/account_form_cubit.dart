import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:spendly/features/user/domain/model/user_resource.dart';
import 'package:spendly/features/user/domain/repository/user_repository.dart';
import 'package:spendly/screens/settings/screens/settings_account/form_builders/account_fg_factory.dart';

part 'account_form_state.dart';

class AccountFormCubit extends Cubit<AccountFormState> {
  AccountFormCubit({
    required this.repository,
    UserResource? resource,
  }) : super(AccountFormState.initial(resource)) {
    init();
  }

  final UserRepository repository;

  FormGroup? _formGroup;
  FormGroup get formGroup => _formGroup ?? FormGroup({});

  void init() {
    _formGroup = AccountFormGroupFactory.create(state.resource);
    assert(_formGroup != null, 'Form has not been initialized!');
    emit(state.copyWith(initialized: true));
  }
}
