// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:image_picker/image_picker.dart' as _i183;
import 'package:injectable/injectable.dart' as _i526;
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart'
    as _i161;
import 'package:shared_preferences/shared_preferences.dart' as _i460;
import 'package:task/core/api/api_consumer.dart' as _i33;
import 'package:task/core/api/dio_consumer.dart' as _i835;
import 'package:task/core/api/dio_log_interceptor.dart' as _i947;
import 'package:task/core/api/network_info.dart' as _i846;
import 'package:task/core/di/di_module.dart' as _i144;
import 'package:task/features/search/data/data_source/remote/search_remote_data_source_impl.dart'
    as _i247;
import 'package:task/features/search/data/data_source/remote/search_salons_remote_data_source.dart'
    as _i185;
import 'package:task/features/search/data/repository/search_repository.dart'
    as _i169;
import 'package:task/features/search/data/repository/search_repository_impl.dart'
    as _i524;
import 'package:task/features/search/presentation/cubit/search_cubit.dart'
    as _i573;
import 'package:task/features/splash/presentation/cubit/splash_cubit.dart'
    as _i77;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final injectionModule = _$InjectionModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => injectionModule.prefs,
      preResolve: true,
    );
    gh.factory<_i77.SplashCubit>(() => _i77.SplashCubit());
    gh.lazySingleton<_i161.InternetConnection>(
      () => injectionModule.internetConnection,
    );
    gh.lazySingleton<_i361.Dio>(() => injectionModule.dioClient);
    gh.lazySingleton<_i183.ImagePicker>(() => injectionModule.imagePicker);
    gh.lazySingleton<_i947.DioLogInterceptor>(() => _i947.DioLogInterceptor());
    gh.factory<_i846.NetworkInfo>(
      () => _i846.NetworkInfoImpl(
        internetConnection: gh<_i161.InternetConnection>(),
      ),
    );
    gh.lazySingleton<_i33.ApiConsumer>(
      () => _i835.DioApiConsumer(
        networkInfo: gh<_i846.NetworkInfo>(),
        dioClient: gh<_i361.Dio>(),
      ),
    );
    gh.factory<_i185.SearchRemoteDataSource>(
      () =>
          _i247.SearchRemoteDataSourceImpl(apiConsumer: gh<_i33.ApiConsumer>()),
    );
    gh.factory<_i169.SearchRepository>(
      () => _i524.BarbersSalonsRepositoryImpl(
        remoteDataSource: gh<_i185.SearchRemoteDataSource>(),
      ),
    );
    gh.factory<_i573.SearchCubit>(
      () => _i573.SearchCubit(gh<_i169.SearchRepository>()),
    );
    return this;
  }
}

class _$InjectionModule extends _i144.InjectionModule {}
