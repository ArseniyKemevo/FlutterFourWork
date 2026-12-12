import 'package:dio/dio.dart';
import 'package:four_practic_work/api_service.dart';
import 'package:four_practic_work/token_interceptor.dart';
import 'package:get_it/get_it.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

final getIt = GetIt.instance;

void setupDi() {
  if (getIt.isRegistered<Dio>()) {
    return;
  }

  final tokenInterceptor = TokenInterceptor(
    apiKey: 'YpTLguqkJEfS1PGpirYH0zAuTRrN71LhnK6riGTt',
  );

  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.api-ninjas.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  dio.interceptors.add(tokenInterceptor);
  dio.interceptors.add(
    PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
    ),
  );

  getIt.registerSingleton<TokenInterceptor>(tokenInterceptor);
  getIt.registerSingleton<Dio>(dio);
  getIt.registerSingleton<ApiService>(ApiService(dio));
}
