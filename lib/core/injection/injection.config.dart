// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:brain_forge/core/client/api_client.dart' as _i195;
import 'package:brain_forge/core/injection/modules/dio_module.dart' as _i448;
import 'package:brain_forge/core/router/app_router.dart' as _i834;
import 'package:brain_forge/lib/features/character/data/repository/character_repository.dart'
    as _i781;
import 'package:brain_forge/lib/features/character/domain/service/character_service.dart'
    as _i720;
import 'package:brain_forge/lib/features/character/presentation/cubit/character_cubit.dart'
    as _i822;
import 'package:brain_forge/lib/features/home/data/repository/home_repository.dart'
    as _i44;
import 'package:brain_forge/lib/features/home/domain/services/home_service.dart'
    as _i711;
import 'package:brain_forge/lib/features/home/presnetation/cubit/home_cubit.dart'
    as _i355;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModules = _$AppModules();
    gh.lazySingleton<_i361.Dio>(() => appModules.dio);
    gh.lazySingleton<_i195.ApiClient>(() => appModules.apiClient);
    gh.lazySingleton<_i834.AppRouter>(() => _i834.AppRouter());
    gh.factory<_i44.HomeRepository>(
      () => _i44.HomeRepositoryImpl(gh<_i195.ApiClient>()),
    );
    gh.factory<_i781.CharacterRepository>(
      () => _i781.CharacterRepositoryImpl(gh<_i195.ApiClient>()),
    );
    gh.factory<_i711.HomeService>(
      () => _i711.HomeServiceImpl(gh<_i44.HomeRepository>()),
    );
    gh.factory<_i355.HomeCubit>(() => _i355.HomeCubit(gh<_i711.HomeService>()));
    gh.factory<_i720.CharacterService>(
      () => _i720.CharacterServiceImpl(gh<_i781.CharacterRepository>()),
    );
    gh.factory<_i822.CharacterCubit>(
      () => _i822.CharacterCubit(gh<_i720.CharacterService>()),
    );
    return this;
  }
}

class _$AppModules extends _i448.AppModules {}
