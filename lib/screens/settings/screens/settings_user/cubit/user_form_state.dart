part of 'user_form_cubit.dart';

class UserFormState extends Equatable {
  const UserFormState._({
    required this.initialized,
    required this.pending,
    required this.resource,
  });

  factory UserFormState.initial(UserResource? resource) {
    return UserFormState._(
      initialized: false,
      pending: false,
      resource: resource,
    );
  }

  final bool initialized;
  final bool pending;
  final UserResource? resource;

  UserFormState copyWith({
    bool? initialized,
    bool? pending,
    UserResource? resource,
  }) {
    return UserFormState._(
      initialized: initialized ?? this.initialized,
      pending: pending ?? this.pending,
      resource: resource ?? this.resource,
    );
  }

  @override
  List<Object?> get props => [
    initialized,
    pending,
    resource,
  ];
}
