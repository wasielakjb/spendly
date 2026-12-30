import 'dart:ui';

import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:spendly/core/domain/model/json.dart';

@singleton
class LocaleCubit extends HydratedCubit<Locale> {
  LocaleCubit() : super(const Locale('en'));

  void update(Locale locale) {
    if (state == locale) return;
    emit(locale);
  }

  @override
  Locale? fromJson(Json json) {
    return json['countryCode'] != null
        ? Locale(json['countryCode'] as String)
        : null;
  }

  @override
  Json? toJson(Locale state) {
    return {'countryCode': state.countryCode};
  }
}
