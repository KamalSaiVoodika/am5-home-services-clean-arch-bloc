import 'package:dio/dio.dart';

class NoInternetException extends DioException {
  NoInternetException({required super.requestOptions});

  @override
  String get message => "No Internet Connection available.";
}