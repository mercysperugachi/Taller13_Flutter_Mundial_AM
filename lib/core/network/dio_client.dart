import 'package:dio/dio.dart';

class DioClient {
  final Dio dio;

  DioClient._(this.dio);

  factory DioClient({
    String? baseUrl,
    Map<String, dynamic>? defaultHeaders,
    Duration? timeout,
  }) {
    final options = BaseOptions(
      baseUrl: baseUrl ?? '',
      connectTimeout: timeout?.inMilliseconds ?? 10000,
      receiveTimeout: timeout?.inMilliseconds ?? 10000,
      headers: defaultHeaders ?? {'Content-Type': 'application/json'},
    );

    final dio = Dio(options);

    dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));

    return DioClient._(dio);
  }
}
