import 'package:sealed_currencies/sealed_currencies.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:spendly/features/user/domain/model/user_resource.dart';

abstract class SpendlyMocks {
  static UserResource get userResource => UserResource(
    id: '0',
    username: BoneMock.name,
    email: BoneMock.email,
    phone: BoneMock.phone,
    currency: const FiatCurrency.usd(),
  );
}
