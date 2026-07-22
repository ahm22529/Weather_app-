import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:weather/core/error/server_error.dart';
import 'package:weather/core/network/base_api_services.dart';
import 'package:weather/core/network/end_point.dart';

class DioImpl extends DioHelper {
  DioImpl._();

  static final DioImpl _instance = DioImpl._();

  factory DioImpl() => _instance;

  static const Duration _defaultTimeout = Duration(seconds: 30);

  Map<String, String> _apiHeaders({
    required bool isMultipart,
    String? token,
  }) {
    return {
      if (isMultipart) 'Content-Type': 'multipart/form-data',
      if (!isMultipart) 'Content-Type': 'application/json',
      if (!isMultipart) 'Accept': 'application/json',
      if (isMultipart) 'Accept': '*/*',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  late final Dio dio = _createDio();

  Dio _createDio() {
    final client = Dio(
      BaseOptions(
        baseUrl: EndPoints.baseUrl,
        receiveDataWhenStatusError: true,
        connectTimeout: _defaultTimeout,
        receiveTimeout: _defaultTimeout,
        sendTimeout: _defaultTimeout,
      ),
    );

    if (kDebugMode) {
      client.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: true,
          maxWidth: 100,
        ),
      );
    }

    return client;
  }

  Map<String, dynamic> _withApiKey(dynamic query) {
    final map = <String, dynamic>{
      'key': EndPoints.apiKey,
    };
    if (query is Map) {
      map.addAll(Map<String, dynamic>.from(query));
    }
    return map;
  }

  Map<String, dynamic> _redactedQuery(dynamic query) {
    final map = _withApiKey(query);
    map['key'] = '***';
    return map;
  }

  @override
  Future<dynamic> get({
    String? base,
    required String endPoint,
    dynamic data,
    dynamic query,
    String? token,
    CancelToken? cancelToken,
    int? timeOut,
    bool isMultipart = false,
  }) async {
    final requestTimeouts = _resolveTimeouts(timeOut);

    dio.options.headers = _apiHeaders(isMultipart: isMultipart, token: token);
    dio.options.baseUrl = base ?? EndPoints.baseUrl;

    if (kDebugMode) {
      debugPrint('URL => ${dio.options.baseUrl}$endPoint');
      debugPrint('Query => ${_redactedQuery(query)}');
    }

    return await request(
      call: () async => await dio.get(
        endPoint,
        queryParameters: _withApiKey(query),
        data: data,
        cancelToken: cancelToken,
        options: Options(
          connectTimeout: requestTimeouts.connect,
          receiveTimeout: requestTimeouts.receive,
          sendTimeout: requestTimeouts.send,
        ),
      ),
    );
  }

  @override
  Future<dynamic> post({
    String? base,
    required String endPoint,
    dynamic data,
    dynamic query,
    String? token,
    ProgressCallback? progressCallback,
    CancelToken? cancelToken,
    int? timeOut,
    bool isMultipart = false,
  }) async {
    final requestTimeouts = _resolveTimeouts(timeOut);

    dio.options.headers = _apiHeaders(isMultipart: isMultipart, token: token);
    dio.options.baseUrl = base ?? EndPoints.baseUrl;

    return await request(
      call: () async => await dio.post(
        endPoint,
        data: data,
        queryParameters: _withApiKey(query),
        onSendProgress: progressCallback,
        cancelToken: cancelToken,
        options: Options(
          connectTimeout: requestTimeouts.connect,
          receiveTimeout: requestTimeouts.receive,
          sendTimeout: requestTimeouts.send,
        ),
      ),
    );
  }

  Future<dynamic> put({
    String? base,
    required String endPoint,
    dynamic data,
    dynamic query,
    String? token,
    ProgressCallback? progressCallback,
    CancelToken? cancelToken,
    int? timeOut,
    bool isMultipart = false,
  }) async {
    final requestTimeouts = _resolveTimeouts(timeOut);

    dio.options.headers = _apiHeaders(isMultipart: isMultipart, token: token);
    dio.options.baseUrl = base ?? EndPoints.baseUrl;

    return await request(
      call: () async => await dio.put(
        endPoint,
        data: data,
        queryParameters: _withApiKey(query),
        onSendProgress: progressCallback,
        cancelToken: cancelToken,
        options: Options(
          connectTimeout: requestTimeouts.connect,
          receiveTimeout: requestTimeouts.receive,
          sendTimeout: requestTimeouts.send,
        ),
      ),
    );
  }

  Future<dynamic> delete({
    String? base,
    required String endPoint,
    dynamic data,
    dynamic query,
    String? token,
    int? timeOut,
    bool isMultipart = false,
  }) async {
    final requestTimeouts = _resolveTimeouts(timeOut);

    dio.options.headers = _apiHeaders(isMultipart: isMultipart, token: token);
    dio.options.baseUrl = base ?? EndPoints.baseUrl;

    return await request(
      call: () async => await dio.delete(
        endPoint,
        data: data,
        queryParameters: _withApiKey(query),
        options: Options(
          connectTimeout: requestTimeouts.connect,
          receiveTimeout: requestTimeouts.receive,
          sendTimeout: requestTimeouts.send,
        ),
      ),
    );
  }

  ({Duration connect, Duration receive, Duration send}) _resolveTimeouts(
    int? timeOut,
  ) {
    if (timeOut != null) {
      final duration = Duration(seconds: timeOut);
      return (connect: duration, receive: duration, send: duration);
    }
    return (
      connect: dio.options.connectTimeout ?? _defaultTimeout,
      receive: dio.options.receiveTimeout ?? _defaultTimeout,
      send: dio.options.sendTimeout ?? _defaultTimeout,
    );
  }

  @override
  Future download({required String url}) async {
    return await Dio().get(
      url,
      options: Options(
        responseType: ResponseType.bytes,
        followRedirects: false,
        validateStatus: (status) => status != null && status < 500,
      ),
    );
  }
}

extension on DioImpl {
  Future request({
    required Future<Response> Function() call,
  }) async {
    try {
      final r = await call.call();
      if (kDebugMode) {
        debugPrint('Response_Data => ${r.data}');
        debugPrint('Response_Code => ${r.statusCode}');
      }
      return r;
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint('Error_Message => ${e.message}');
        debugPrint('Error_Error => ${e.error}');
        debugPrint('Error_Type => ${e.type}');
      }

      switch (e.type) {
        case DioExceptionType.cancel:
          throw PrimaryServerException(
            code: 100,
            error: e.toString(),
            message: 'Request has been canceled',
          );

        case DioExceptionType.connectionTimeout:
          throw PrimaryServerException(
            code: 100,
            error: e.toString(),
            message: 'Connection timeout. Please try again.',
          );

        case DioExceptionType.sendTimeout:
          throw PrimaryServerException(
            code: 100,
            error: e.toString(),
            message: 'Send timeout. Please try again.',
          );

        case DioExceptionType.receiveTimeout:
          throw PrimaryServerException(
            code: 100,
            error: e.toString(),
            message: 'Receive timeout. Please try again.',
          );

        case DioExceptionType.badResponse:
          throw _handleBadResponse(e);

        case DioExceptionType.connectionError:
          throw PrimaryServerException(
            code: 100,
            error: e.toString(),
            message: 'No internet connection.',
          );

        case DioExceptionType.unknown:
        case DioExceptionType.badCertificate:
        case DioExceptionType.transformTimeout:
          final details = e.message ?? e.error?.toString() ?? '';
          final isNetwork = details.toLowerCase().contains('socket') ||
              details.toLowerCase().contains('network') ||
              details.toLowerCase().contains('failed host lookup');
          throw PrimaryServerException(
            code: 100,
            error: e.toString(),
            message: isNetwork
                ? 'No internet connection.'
                : (details.isNotEmpty
                    ? details
                    : 'Unexpected network error. Please try again.'),
          );
      }
    } on PrimaryServerException {
      rethrow;
    } catch (e) {
      throw PrimaryServerException(
        code: 100,
        error: e.toString(),
        message: 'Unexpected error occurred.',
      );
    }
  }

  PrimaryServerException _handleBadResponse(DioException e) {
    final status = e.response?.statusCode ?? 400;
    final data = e.response?.data;

    String message = 'Something went wrong';
    String error = e.toString();
    int code = status;

    if (data is Map) {
      final nested = data['error'];
      if (nested is Map) {
        message = nested['message']?.toString() ?? message;
        error = nested['message']?.toString() ?? error;
        code = nested['code'] is int
            ? nested['code'] as int
            : int.tryParse('${nested['code']}') ?? status;
      } else if (data['message'] != null) {
        message = data['message'].toString();
        error = message;
      }
    }

    switch (status) {
      case 400:
      case 404:
        return PrimaryServerException(
          code: code,
          error: error,
          message: message.isNotEmpty ? message : 'Invalid city name.',
        );
      case 401:
        return PrimaryServerException(
          code: 401,
          error: error,
          message: message.isNotEmpty ? message : 'Invalid API key.',
        );
      case 403:
        return PrimaryServerException(
          code: 403,
          error: error,
          message: message.isNotEmpty ? message : 'Access denied.',
        );
      case 500:
      case 503:
        return PrimaryServerException(
          code: status,
          error: error,
          message: message.isNotEmpty ? message : 'Server error. Try again later.',
        );
      default:
        return PrimaryServerException(
          code: code,
          error: error,
          message: message,
        );
    }
  }
}
