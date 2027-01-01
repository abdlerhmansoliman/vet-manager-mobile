import 'package:dio/dio.dart';
import '../config/app_env.dart';
import '../storage/secure_storage_service.dart';
import 'error_interceptor.dart';
import 'idempotency_interceptor.dart';
import 'locale_interceptor.dart';
import 'tenant_interceptor.dart';

/// Central HTTP Client for VetManager Mobile Application.
///
/// Pre-configured with:
/// - Base URL configuration
/// - 15-second connect/receive timeouts
/// - [LocaleInterceptor] for Accept-Language header injection
/// - [TenantInterceptor] for automatic tenant & auth header injection
/// - [IdempotencyInterceptor] for UUID v7 idempotency protection on state changes
/// - [ErrorInterceptor] for mapping HTTP errors to domain exceptions
class ApiClient {
  static const String defaultBaseUrl = AppEnv.apiBaseUrl;
  static const Duration defaultTimeout = Duration(seconds: 15);

  final Dio _dio;
  final ISecureStorageService _storageService;
  final String Function()? _localeProvider;

  ApiClient({
    String baseUrl = defaultBaseUrl,
    ISecureStorageService? storageService,
    String Function()? localeProvider,
    Dio? dio,
  })  : _storageService = storageService ?? SecureStorageService(),
        _localeProvider = localeProvider,
        _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: baseUrl,
                connectTimeout: defaultTimeout,
                receiveTimeout: defaultTimeout,
                sendTimeout: defaultTimeout,
                headers: {
                  'Accept': 'application/json',
                  'Content-Type': 'application/json',
                },
              ),
            ) {
    _setupInterceptors();
  }

  void _setupInterceptors() {
    _dio.interceptors.addAll([
      LocaleInterceptor(localeProvider: _localeProvider ?? () => 'en'),
      TenantInterceptor(storageService: _storageService),
      IdempotencyInterceptor(),
      ErrorInterceptor(),
    ]);
  }

  /// Exposed [Dio] instance for repositories and data sources.
  Dio get dio => _dio;

  /// Normalizes request [path] so `/api/v1` is never duplicated when `baseUrl`
  /// already ends with `/api/v1`.
  String normalizePath(String path) {
    final normalizedBase = _dio.options.baseUrl.replaceFirst(RegExp(r'/+$'), '');
    if (normalizedBase.endsWith('/api/v1')) {
      if (path == '/api/v1') return '/';
      if (path.startsWith('/api/v1/')) {
        return path.substring('/api/v1'.length);
      }
    }
    return path;
  }

  /// Helper GET request
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _dio.get<T>(
      normalizePath(path),
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  /// Helper POST request
  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) {
    return _dio.post<T>(
      normalizePath(path),
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
  }

  /// Helper PUT request
  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _dio.put<T>(
      normalizePath(path),
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  /// Helper PATCH request
  Future<Response<T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _dio.patch<T>(
      normalizePath(path),
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  /// Helper DELETE request
  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _dio.delete<T>(
      normalizePath(path),
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }
}
