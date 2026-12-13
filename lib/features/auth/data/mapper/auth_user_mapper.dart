import 'package:sealed_currencies/sealed_currencies.dart';
import 'package:spendly/features/auth/data/network/network_auth_user.dart';
import 'package:spendly/features/auth/domain/model/auth_user.dart';

extension NetworkAuthUserToEntityMapper on NetworkAuthUser {
  AuthUser asEntity() => AuthUser(
    id: id,
    username: username,
    email: email,
    phone: phone,
    currency: FiatCurrency.maybeFromCode(currency) ?? const FiatCurrency.usd(),
    emailVerified: emailVerified,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}
