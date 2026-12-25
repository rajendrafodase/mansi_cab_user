
import 'package:mansi_cab_user/gt_export.dart';


class DioHandler {
  static final DioHandler _instance = DioHandler._internal();

  factory DioHandler() => _instance;

  DioHandler._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: apiBaseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'X-API-Key': 'super-secret-api-key',
        },
      ),
    );
    _dio.interceptors.add(
      InterceptorsWrapper(
        onError: (DioException error, ErrorInterceptorHandler handler) async {
          if (getUserToken().isNotEmpty) {
            if (error.response?.statusCode == 401) {
              Logger.log("401 UNAUTHORIZED - TOKEN EXPIRED");

              final requestOptions = error.requestOptions;

              // Prevent infinite retry
              if (requestOptions.extra['retried'] == true) {
                return handler.next(error);
              }

              try {
                // Refresh token
                final newToken = await refreshAccessToken();

                if (newToken != null && newToken.isNotEmpty) {
                  Logger.log("TOKEN REFRESHED SUCCESSFULLY");

                  requestOptions.extra['retried'] = true;

                  // Update Authorization header
                  requestOptions.headers['Authorization'] = 'Bearer $newToken';

                  // Retry original request
                  final retryResponse = await _dio.fetch(requestOptions);

                  return handler.resolve(retryResponse);
                }
              } catch (e) {
                Logger.log("TOKEN REFRESH FAILED: $e");
              }
            }
          }

          return handler.next(error);
        },

        onResponse: (response, handler) {
          handler.next(response);
        },
      ),
    );
    _dio.interceptors.add(
      LogInterceptor(requestBody: true, responseBody: true),
    );
  }

  late Dio _dio;

  /// TOKEN SET
  void setToken(String token) {
    _dio.options.headers["Authorization"] = "Bearer $token";
  }

  Future<String?> refreshAccessToken() async {
    try {
      final refreshToken = await getRefreshToken();

      if (refreshToken == null || refreshToken.isEmpty) {
        return null;
      }

      final response = await _dio.post(
        '$apiBaseUrl${ApiEndpoint.instance.refreshToken}',
        data: {"refresh_token": refreshToken},
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            'X-API-Key': 'super-secret-api-key',
          },
        ),
      );

      Logger.log("REFRESH RESPONSE: ${response.data}");

      if (response.statusCode == 200) {
        final data = response.data;

        if (data['status'] == 'success' ||
            data['status'] == 1 ||
            data['status'] == true) {
          final newAccessToken = data['access_token'] ?? data['token'];

          final newRefreshToken = data['refresh_token'];

          if (newAccessToken != null) {
            await saveAccessToken(newAccessToken.toString());

            if (newRefreshToken != null) {
              await saveRefreshToken(newRefreshToken.toString());
            }

            setToken(newAccessToken.toString());

            return newAccessToken.toString();
          }
        }
      } else {

        SecurePreferences.instance.preferences.clear();
        await getItInstance.reset();
        setupLocator();
        Context().pushReplacement(LoginScreen());
      }
    } catch (e) {
      Logger.log("REFRESH TOKEN ERROR: $e");
    }

    return null;
  }

  /// COMMON GET METHOD
  Future<ApiResponse<dynamic>> get(
    String endPoint, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      bool isInternet = await NetworkService.isConnected();

      if (!isInternet) {
        return ApiResponse(status: false, message: "No Internet Connection");
      }

      Response response = await _dio.get(
        endPoint,
        queryParameters: queryParameters,
      );

      return _returnResponse(response);
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return ApiResponse(status: false, message: e.toString());
    }
  }

  /// COMMON POST METHOD
  Future<ApiResponse<dynamic>> post(
    String endPoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      bool isInternet = await NetworkService.isConnected();

      if (!isInternet) {
        return ApiResponse(status: false, message: "No Internet Connection");
      }

      Response response = await _dio.post(
        endPoint,
        data: data,
        queryParameters: queryParameters,
      );

      return _returnResponse(response);
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return ApiResponse(status: false, message: e.toString());
    }
  }

  Future<ApiResponse<dynamic>> videoPost(
    String endPoint, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    ProgressCallback? onSendProgress,
  }) async {
    try {
      bool isInternet = await NetworkService.isConnected();

      if (!isInternet) {
        return ApiResponse(status: false, message: "No Internet Connection");
      }

      Response response = await _dio.post(
        endPoint,
        data: data,
        queryParameters: queryParameters,
        onSendProgress: onSendProgress,
      );

      return _returnResponse(response);
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return ApiResponse(status: false, message: e.toString());
    }
  }

  /// COMMON PUT METHOD
  Future<ApiResponse<dynamic>> put(String endPoint, {dynamic data}) async {
    try {
      bool isInternet = await NetworkService.isConnected();

      if (!isInternet) {
        return ApiResponse(status: false, message: "No Internet Connection");
      }

      Response response = await _dio.put(endPoint, data: data);

      return _returnResponse(response);
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return ApiResponse(status: false, message: e.toString());
    }
  }

  /// COMMON DELETE METHOD
  Future<ApiResponse<dynamic>> delete(String endPoint, {dynamic data}) async {
    try {
      bool isInternet = await NetworkService.isConnected();

      if (!isInternet) {
        return ApiResponse(status: false, message: "No Internet Connection");
      }

      Response response = await _dio.delete(endPoint, data: data);

      return _returnResponse(response);
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return ApiResponse(status: false, message: e.toString());
    }
  }

  /// SUCCESS RESPONSE
  ApiResponse<dynamic> _returnResponse(Response response) {
    Logger.log("STATUS CODE :${response.statusCode}");
    Logger.log("RESPONSE : ${response.data}");
    final data = response.data;

    // API returns 200 but token is expired
    if (getUserToken().isNotEmpty) {
      if (data is Map<String, dynamic>) {
        final bool isExpired = data['isExpired'] == true;

        if (isExpired) {
          // Token expired
          // Don't refresh directly here if refreshToken() uses the same method.
          Logger.log("TOKEN EXPIRED");

          return ApiResponse(
            status: false,
            message: data['error'] ?? "Session expired",
            statusCode: 401,
            data: data,
          );
        }
      }
    }
    switch (response.statusCode) {
      case 200:
      case 201:
        return ApiResponse(
          status: true,
          message: response.data['message'] ?? "Success",
          data: response.data,
          statusCode: response.statusCode,
        );

      case 400:
        return ApiResponse(
          status: false,
          message: response.data['message'] ?? "Bad Request",
          statusCode: response.statusCode,
        );

      case 401:
        return ApiResponse(
          status: false,
          message: "Unauthorized",
          statusCode: response.statusCode,
        );

      case 404:
        return ApiResponse(
          status: false,
          message: "API Not Found",
          statusCode: response.statusCode,
        );

      case 500:
        return ApiResponse(
          status: false,
          message: "Server Error",
          statusCode: response.statusCode,
        );

      default:
        return ApiResponse(
          status: false,
          message: "Something went wrong",
          statusCode: response.statusCode,
        );
    }
  }

  /// ERROR HANDLE
  ApiResponse<dynamic> _handleDioError(DioException error) {
    Logger.log("DIO ERROR : ${error.message}");

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return ApiResponse(status: false, message: "Connection Timeout");

      case DioExceptionType.sendTimeout:
        return ApiResponse(status: false, message: "Send Timeout");

      case DioExceptionType.receiveTimeout:
        return ApiResponse(status: false, message: "Receive Timeout");

      case DioExceptionType.badResponse:
        return ApiResponse(
          status: false,
          message: error.response?.data['error'] ?? "Bad Response",
          statusCode: error.response?.statusCode,
        );

      case DioExceptionType.cancel:
        return ApiResponse(status: false, message: "Request Cancelled");

      case DioExceptionType.connectionError:
        return ApiResponse(status: false, message: "No Internet Connection");

      default:
        return ApiResponse(status: false, message: "Unexpected Error Occurred");
    }
  }

  Future<void> saveAccessToken(String string) async {
    SecurePreferences.instance.preferences.setString(
      PreferenceConstants.instance.userToken,
      string,
    );
  }

  Future<void> saveRefreshToken(String string) async {
    SecurePreferences.instance.preferences.setString(
      PreferenceConstants.instance.userRefreshToken,
      string,
    );
  }
}
