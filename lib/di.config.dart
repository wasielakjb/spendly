// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:spendly/app/cubits/locale_cubit.dart' as _i896;
import 'package:spendly/app/cubits/theme_cubit.dart' as _i515;
import 'package:spendly/app/router/app_router.dart' as _i595;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.singleton<_i896.LocaleCubit>(() => _i896.LocaleCubit());
    gh.singleton<_i515.ThemeCubit>(() => _i515.ThemeCubit());
    gh.singleton<_i595.AppRouter>(() => _i595.AppRouter());
    return this;
  }
}
