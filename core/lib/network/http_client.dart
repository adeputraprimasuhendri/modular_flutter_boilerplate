import 'api_response.dart';

abstract class HttpClient {
  Future<ApiResponse<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  });
  Future<ApiResponse<T>> post<T>(
    String path,
    Object body, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  });
  Future<ApiResponse<T>> put<T>(
    String path,
    Object body, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  });
  Future<ApiResponse<T>> delete<T>(
    String path, {
    Object? body,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  });
  Future<ApiResponse<T>> patch<T>(
    String path,
    Object body, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  });
}
