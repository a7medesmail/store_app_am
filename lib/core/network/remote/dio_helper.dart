import 'package:dart_either/dart_either.dart';
import 'package:dio/dio.dart';
import 'package:store_app_am/core/network/remote/api_endpoint.dart';

class DioHelper {
  static Dio? dio;

  static void init() {
    if (dio != null) {
      return;
    }
    dio = Dio(
      BaseOptions(
        baseUrl: '$baseUrl$apiVersion',
      ),
    );
  }

// singleton
  static Dio getDio() {
    if (dio != null) {
      return dio!;
    }
    init();
    return dio!;
  }

  static Future<Either<String, dynamic>> get({
    required String path,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      Response response = await getDio().get(
        path,
        // queryParameters: {'limit': 30, ...?queryParameters},
      );

      return Right(response.data);
    } on DioException catch (e) {
      return Left(e.response.toString());
    } catch (e) {
      return Left(e.toString());
    }
  }
}
