

import 'package:get_it/get_it.dart';
import 'package:get_storage/get_storage.dart';

import 'package:http/http.dart' as http;
import 'package:umtc/features/auth/data/datasource/AuthDataSource.dart';
import 'package:umtc/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:umtc/features/auth/domain/repositories/auth_repository.dart';

import 'common/config/app_config.dart';
import 'common/config/app_url_config.dart';
import 'common/utils/NetworkInfo.dart';
import 'common/utils/SessionManager.dart';
var getIt=GetIt.I;
http.Client httpClient=http.Client();

Future<void> init()async{
  getIt.registerSingleton<AppConfig>(AppUrlConfig());
  getIt.registerSingleton<NetworkInfo>(NetworkInfoImpl());
  getIt.registerSingleton<SessionManager>(SessionManager());
  //Local Storage
  await GetStorage.init();
  getIt.registerLazySingleton<GetStorage>(() => GetStorage());

  String baseUrl=getIt<AppConfig>().baseUrl;
  //print("MYBASE URL=$baseUrl");
  getIt.registerLazySingleton<AuthDataSource>(() => AuthDataSource(httpClient, baseUrl: baseUrl));
  getIt.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl( getIt(),  getIt()));
}