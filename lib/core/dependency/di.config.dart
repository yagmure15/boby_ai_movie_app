// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../logger/log_it.dart' as _i1068;
import '../module/api_client/api_client.dart' as _i623;
import '../module/router_module.dart' as _i472;
import '../module/token_module.dart' as _i314;
import '../routing/router.dart' as _i253;

// initializes the registration of main-scope dependencies inside of GetIt
_i174.GetIt init(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) {
  final gh = _i526.GetItHelper(getIt, environment, environmentFilter);
  final routerModule = _$RouterModule();
  final tokenModule = _$TokenModule();
  gh.lazySingleton<_i1068.LogIt>(() => _i1068.LogIt());
  gh.lazySingleton<_i623.ApiClient>(() => _i623.ApiClient());
  gh.lazySingleton<_i253.AppRouter>(() => routerModule.appRouter);
  gh.lazySingleton<_i558.FlutterSecureStorage>(
    () => tokenModule.flutterSecureStorage,
  );
  return getIt;
}

class _$RouterModule extends _i472.RouterModule {}

class _$TokenModule extends _i314.TokenModule {}
