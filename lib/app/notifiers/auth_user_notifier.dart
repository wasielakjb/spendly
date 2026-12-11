import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:rxdart/rxdart.dart';
import 'package:spendly/features/auth/domain/model/auth_user.dart';
import 'package:spendly/features/auth/domain/repository/auth_repository.dart';

class AuthUserNotifier extends ValueNotifier<AuthUser?> {
  AuthUserNotifier({
    required AuthRepository repository,
  }) : super(null) {
    _subscription = repository.userStream.whereNotNull().listen(
      (event) => value = event,
    );
  }

  late final StreamSubscription<AuthUser> _subscription;

  @override
  Future<void> dispose() async {
    await _subscription.cancel();
    super.dispose();
  }
}
