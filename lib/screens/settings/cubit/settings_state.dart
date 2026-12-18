part of 'settings_cubit.dart';

class SettingsState extends Equatable {
  const SettingsState({this.user});

  final UserResource? user;

  bool get pending => user == null;

  SettingsState copyWith({UserResource? user}) {
    return SettingsState(user: user ?? this.user);
  }

  @override
  List<Object?> get props => [user];
}
