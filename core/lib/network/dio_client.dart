import 'package:dio/dio.dart';
import '../../base/failure.dart';
import 'api_response.dart';
import 'http_client.dart';

class DioClient implements HttpClient {
  final Dio _dio;

  DioClient(this._dio);

  @override
  Future<ApiResponse<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      return _mapResponse<T>(response);
    } on DioException catch (e) {
      throw _mapDioError(e);
    } catch (e) {
      throw const UnknownFailure('Unexpected error occurred');
    }
  }

  @override
  Future<ApiResponse<T>> post<T>(
    String path,
    Object body, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.post<T>(
        path,
        data: body,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      return _mapResponse<T>(response);
    } on DioException catch (e) {
      throw _mapDioError(e);
    } catch (e) {
      throw const UnknownFailure('Unexpected error occurred');
    }
  }

  @override
  Future<ApiResponse<T>> put<T>(
    String path,
    Object body, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.put<T>(
        path,
        data: body,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      return _mapResponse<T>(response);
    } on DioException catch (e) {
      throw _mapDioError(e);
    } catch (e) {
      throw const UnknownFailure('Unexpected error occurred');
    }
  }

  @override
  Future<ApiResponse<T>> delete<T>(
    String path, {
    Object? body,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.delete<T>(
        path,
        data: body,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      return _mapResponse<T>(response);
    } on DioException catch (e) {
      throw _mapDioError(e);
    } catch (e) {
      throw const UnknownFailure('Unexpected error occurred');
    }
  }

  @override
  Future<ApiResponse<T>> patch<T>(
    String path,
    Object body, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.patch<T>(
        path,
        data: body,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      return _mapResponse<T>(response);
    } on DioException catch (e) {
      throw _mapDioError(e);
    } catch (e) {
      throw const UnknownFailure('Unexpected error occurred');
    }
  }

  ApiResponse<T> _mapResponse<T>(Response<T> response) {
    return ApiResponse<T>(
      data: response.data,
      statusCode: response.statusCode ?? 200,
      message: response.statusMessage,
    );
  }

  AppFailure _mapDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkFailure('Connection timeout');
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        if (statusCode == 401) {
          return const UnauthorizedFailure();
        }
        if (statusCode != null && statusCode >= 500) {
          return ServerFailure('Server error', statusCode);
        }
        return ServerFailure(
          error.response?.statusMessage ?? 'Request failed',
          statusCode,
        );
      case DioExceptionType.cancel:
        return const UnknownFailure('Request cancelled');
      case DioExceptionType.unknown:
        if (error.message?.contains('SocketException') ?? false) {
          return const NetworkFailure('No internet connection');
        }
        return const UnknownFailure('Unexpected error');
      default:
        return const UnknownFailure('Something went wrong');
    }
  }
}
