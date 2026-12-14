// import 'package:dio/dio.dart';
// import 'api_endpoints.dart';
// import 'api_response.dart';
//
// class DioClient {
//   late final Dio _dio;
//
//   DioClient() {
//     _dio = Dio(
//       BaseOptions(
//         baseUrl: ApiEndpoints.baseUrl,
//         connectTimeout: const Duration(seconds: 20),
//         receiveTimeout: const Duration(seconds: 20),
//         headers: {
//           'Accept': 'application/json',
//           'Content-Type': 'application/json',
//         },
//       ),
//     );
//
//     _dio.interceptors.add(
//       InterceptorsWrapper(
//         onRequest: (options, handler) {
//           print('[API REQ] ${options.method} ${options.uri}');
//           return handler.next(options);
//         },
//         onError: (e, handler) {
//           print('[API ERR] ${e.requestOptions.uri} -> ${e.message}');
//           return handler.next(e);
//         },
//       ),
//     );
//   }
//
//   Future<ApiResponse> postJson(
//       String path, {
//         Map<String, dynamic>? body,
//       }) async {
//     try {
//       final res = await _dio.post(path, data: body ?? {});
//       return ApiResponse.fromJson(res.data, statusCode: res.statusCode);
//     } on DioException catch (e) {
//       return _handleDioError(e);
//     } catch (e) {
//       return ApiResponse.error(e.toString());
//     }
//   }
//
//   Future<ApiResponse> postMultipart(
//       String path, {
//         required FormData formData,
//       }) async {
//     try {
//       final res = await _dio.post(
//         path,
//         data: formData,
//         options: Options(contentType: 'multipart/form-data'),
//       );
//       return ApiResponse.fromJson(res.data, statusCode: res.statusCode);
//     } on DioException catch (e) {
//       return _handleDioError(e);
//     } catch (e) {
//       return ApiResponse.error(e.toString());
//     }
//   }
//
//   ApiResponse _handleDioError(DioException e) {
//     final data = e.response?.data;
//     if (data is Map<String, dynamic>) {
//       return ApiResponse.fromJson(data, statusCode: e.response?.statusCode);
//     }
//     return ApiResponse.error(
//       e.message ?? 'Network error. Please check server connection.',
//     );
//   }
// }

import 'package:dio/dio.dart';
import 'api_endpoints.dart';
import 'api_response.dart';

class DioClient {
  late final Dio _dio;

  DioClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          print('[API REQ] ${options.method} ${options.uri}');
          return handler.next(options);
        },
        onError: (e, handler) {
          print('[API ERR] ${e.requestOptions.uri} -> ${e.message}');
          return handler.next(e);
        },
      ),
    );
  }

  Future<ApiResponse> postJson(
      String path, {
        Map<String, dynamic>? body,
      }) async {
    try {
      final res = await _dio.post(path, data: body ?? {});
      return ApiResponse.fromJson(res.data, statusCode: res.statusCode);
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse> postMultipart(
      String path, {
        required FormData formData,
      }) async {
    try {
      final res = await _dio.post(
        path,
        data: formData,
        options: Options(contentType: 'multipart/form-data'),
      );
      return ApiResponse.fromJson(res.data, statusCode: res.statusCode);
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  ApiResponse _handleDioError(DioException e) {
    final data = e.response?.data;
    if (data is Map<String, dynamic>) {
      return ApiResponse.fromJson(data, statusCode: e.response?.statusCode);
    }
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return ApiResponse.error(
        'Server is taking too long to respond. Please try again.',
      );
    }
    return ApiResponse.error(
      e.message ?? 'Network error. Please check server connection.',
    );
  }
}