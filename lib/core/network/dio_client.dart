import 'dart:developer' as developer;

import 'package:am5_home_services_clean_arch_bloc/core/errors/failures.dart';
import 'package:am5_home_services_clean_arch_bloc/core/network/network_info.dart';
import 'package:dio/dio.dart';

class DioClient {
  final Dio _dio;
  final NetworkInfo networkInfo = NetworkInfoImpl();

  DioClient() : _dio = Dio(BaseOptions(baseUrl: 'https://dummyjson.com', connectTimeout: const Duration(seconds: 10), receiveTimeout: const Duration(seconds: 10))) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          developer.log('🌐 API REQUEST: [${options.method}] -> ${options.baseUrl}${options.path} - ${options.data}');

          // Check internet connection before making the API call
          if (!await networkInfo.isConnected) {
            return handler.reject(NoInternetException(requestOptions: options));
          }
          return handler.next(options);
        },

        onError: (DioException e, handler) {
          developer.log('⚠️ API NETWORK DEBUG ERROR caught by Interceptor: [${e.response?.statusCode}] -> Message: ${e.message}', error: e.error);
          return handler.next(e);
        },
      ),
    );
  }

  Dio get dio => _dio;
}
