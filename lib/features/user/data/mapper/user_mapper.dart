import 'package:sealed_currencies/sealed_currencies.dart';
import 'package:spendly/features/user/data/network/network_user.dart';
import 'package:spendly/features/user/domain/model/user_resource.dart';

extension NetworkUserToEntityMapper on NetworkUser {
  UserResource asEntity() => UserResource(
    id: id, 
    firstName: firstName, 
    lastName: lastName, 
    email: email, 
    phoneNumer: phoneNumer,
    photo: photo, 
    currency: FiatCurrency.maybeFromCode(currency) ?? const FiatCurrency.usd(),
  );
}
