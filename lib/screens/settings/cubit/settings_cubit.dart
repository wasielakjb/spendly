import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:sealed_countries/sealed_countries.dart';
import 'package:spendly/features/auth/domain/repository/auth_repository.dart';
import 'package:spendly/features/user/domain/model/user_resource.dart';
import 'package:spendly/features/user/domain/repository/user_repository.dart';
import 'package:spendly/features/user/domain/request/user_request.dart';

part 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit({
    required this.authRepository,
    required this.userRepository,
  }) : super(const SettingsState()) {
    authRepository.stream
        .asyncExpand((user) => userRepository.watch(user!.uid))
        .listen((value) => emit(state.copyWith(user: value)));
  }

  final AuthRepository authRepository;
  final UserRepository userRepository;

  Future<void> logout() => authRepository.logout();

  Future<void> changeDefaultCurrency(FiatCurrency currency) async {
    final request = UserRequest.fromUserResource(state.user!)
        .copyWith(currency: currency.code);
    await userRepository.update(authRepository.user!.uid, request);
  }
}
