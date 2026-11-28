import 'package:flutter/material.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:spendly/core/json.dart';

@singleton
class ThemeCubit extends HydratedCubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.system);

  void update(ThemeMode theme) {
    if (state == theme) return;
    emit(theme);
  }

  @override
  ThemeMode? fromJson(Json json) {
    return json['themeMode'] != null
        ? ThemeMode.values[json['themeMode'] as int]
        : null;
  }

  @override
  Json? toJson(ThemeMode state) {
    return {'themeMode': state.index};
  }
}
