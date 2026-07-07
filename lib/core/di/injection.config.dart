// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter_nav_di/auth/auth_service.dart' as _i714;
import 'package:flutter_nav_di/items/repositories/item_repository.dart'
    as _i445;
import 'package:flutter_nav_di/items/services/item_service.dart' as _i455;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.singleton<_i714.AuthService>(() => _i714.AuthService());
    gh.lazySingleton<_i445.ItemRepository>(() => _i445.ItemRepository());
    gh.factory<_i455.ItemService>(
        () => _i455.ItemService(gh<_i445.ItemRepository>()));
    return this;
  }
}
