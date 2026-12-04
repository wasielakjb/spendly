// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:firebase_core/firebase_core.dart' as _i982;
import 'package:get_it/get_it.dart' as _i174;
import 'package:google_sign_in/google_sign_in.dart' as _i116;
import 'package:injectable/injectable.dart' as _i526;
import 'package:spendly/app/cubits/locale_cubit.dart' as _i896;
import 'package:spendly/app/cubits/theme_cubit.dart' as _i515;
import 'package:spendly/app/guards/auth_guard.dart' as _i1035;
import 'package:spendly/app/router/app_router.dart' as _i595;
import 'package:spendly/core/di/app_module.dart' as _i295;
import 'package:spendly/features/auth/data/data_source/auth_remote_ds.dart'
    as _i827;
import 'package:spendly/features/auth/data/data_source/user_remote_ds.dart'
    as _i560;
import 'package:spendly/features/auth/data/repository/auth_repository_impl.dart'
    as _i954;
import 'package:spendly/features/auth/domain/repository/auth_repository.dart'
    as _i1048;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    gh.singleton<_i896.LocaleCubit>(() => _i896.LocaleCubit());
    gh.singleton<_i515.ThemeCubit>(() => _i515.ThemeCubit());
    await gh.singletonAsync<_i982.FirebaseApp>(
      () => appModule.getFirebase(),
      preResolve: true,
    );
    await gh.singletonAsync<_i116.GoogleSignIn>(
      () => appModule.getGoogleSignIn(),
      preResolve: true,
    );
    gh.singleton<_i827.AuthRemoteDataSource>(
      () => _i827.AuthRemoteDataSource(),
    );
    gh.lazySingleton<_i59.FirebaseAuth>(() => appModule.firebaseAuth);
    gh.lazySingleton<_i974.FirebaseFirestore>(() => appModule.firestore);
    gh.singleton<_i560.UserRemoteDataSource>(
      () =>
          _i560.UserRemoteDataSource(firestore: gh<_i974.FirebaseFirestore>()),
    );
    gh.singleton<_i1048.AuthRepository>(
      () => _i954.AuthRepositoryImpl(
        authRemoteDS: gh<_i827.AuthRemoteDataSource>(),
        userRemoteDS: gh<_i560.UserRemoteDataSource>(),
      ),
    );
    gh.singleton<_i1035.AuthGuard>(
      () => _i1035.AuthGuard(repository: gh<_i1048.AuthRepository>()),
    );
    gh.singleton<_i595.AppRouter>(
      () => _i595.AppRouter(authGuard: gh<_i1035.AuthGuard>()),
    );
    return this;
  }
}

class _$AppModule extends _i295.AppModule {}
