part of 'account_form_cubit.dart';

class AccountFormState extends Equatable {
  const AccountFormState._({
    required this.initialized,
    required this.pending,
    required this.resource,
  });

  factory AccountFormState.initial(UserResource? resource) {
    return AccountFormState._(
      initialized: false,
      pending: false,
      resource: resource,
    );
  }

  final bool initialized;
  final bool pending;
  final UserResource? resource;

  AccountFormState copyWith({
    bool? initialized,
    bool? pending,
    UserResource? resource,
  }) {
    return AccountFormState._(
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
