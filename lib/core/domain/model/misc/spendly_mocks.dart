import 'package:sealed_currencies/sealed_currencies.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:spendly/features/user/domain/model/user_resource.dart';

abstract class SpendlyMocks {
  static UserResource get userResource => UserResource(
    id: '0',
    firstName: BoneMock.name,
    lastName: BoneMock.name,
    email: BoneMock.email,
    phoneNumer: BoneMock.phone,
    photo: null,
    currency: const FiatCurrency.usd(),
  );
}
