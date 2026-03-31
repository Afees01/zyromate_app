import 'package:dio/dio.dart';
import 'api_constants.dart';

class ApiClient {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
    ),
  );

  Future<Response> post(String path, dynamic data) async {
    return await dio.post(path, data: data);
  }
}