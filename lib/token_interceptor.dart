import 'package:dio/dio.dart';

class TokenInterceptor extends Interceptor {
  String apiKey;

  TokenInterceptor({this.apiKey = ''});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (apiKey.isNotEmpty) {
      options.headers['X-Api-Key'] = apiKey;
    }
    handler.next(options);
  }
}
