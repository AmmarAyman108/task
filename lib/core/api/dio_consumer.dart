import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import '../constants/api_constants.dart';
import '../di/di.dart';
import '../errors/exceptions.dart';
import 'api_consumer.dart';
import 'api_status_codes.dart';
import 'base_response.dart';
import 'dio_log_interceptor.dart';
import 'network_info.dart';

@LazySingleton(as: ApiConsumer)
class DioApiConsumer extends ApiConsumer {
  final Dio dioClient;
  final NetworkInfo networkInfo;

  DioApiConsumer({required this.networkInfo, required this.dioClient}) {
    /// Fix for dio handshake error
    (dioClient.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
      final dioClient = HttpClient();
      dioClient.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      return dioClient;
    };

    /// dio validation
    dioClient.options
      ..baseUrl = ApiConstants.baseUrl
      ..responseType = ResponseType.plain
      ..followRedirects = false
      ..validateStatus = (status) {
        return status! < ApiStatusCodes.internalServerError;
      };

    /// Debug Interceptors
    if (kDebugMode) {
      dioClient.interceptors.add(getIt<DioLogInterceptor>());
    }
  }

  Map<String, dynamic> getHeaders({String? sendToken}) {
    return {
      'Accept': 'application/json',
      'api-key': '11223344',
      'Accept-Language': 'ar',
    };
  }

  @override
  Future get(
    String endPoint, {
    dynamic body,
    Map<String, dynamic>? queryParameters,
    bool formDataIsEnabled = false,
    String? token,
  }) async {
    bool isConnected = await networkInfo.isConnected;
    if (isConnected) {
      try {
        final Response response = await dioClient.get(
          endPoint,
          queryParameters: queryParameters,
          data: formDataIsEnabled ? FormData.fromMap(body!) : body,
          options: Options(headers: getHeaders(sendToken: token)),
        );
        return handleResponseOnly(response: response);
      } on DioException catch (error) {
        return _handelDioError(error: error);
      }
    } else {
      throw NoInternetConnectionException();
    }
  }

  @override
  Future post(
    String endPoint, {
    dynamic body,
    Map<String, dynamic>? queryParameters,
    bool formDataIsEnabled = false,
    String? token,
  }) async {
    bool isConnected = await networkInfo.isConnected;
    if (isConnected) {
      try {
        final Response response = await dioClient.post(
          endPoint,
          queryParameters: queryParameters,
          data: formDataIsEnabled ? FormData.fromMap(body!) : body,
          options: Options(headers: getHeaders(sendToken: token)),
        );
        return handleResponseOnly(response: response);
      } on DioException catch (error) {
        return _handelDioError(error: error);
      }
    } else {
      throw NoInternetConnectionException();
    }
  }

  handleResponseOnly({required Response response}) {
    if (response.statusCode == 200 || response.statusCode == 201) {
      return _handleResponseAsJson(response: response);
    } else if (response.statusCode == 422 || response.statusCode == 400) {
      return _handleResponseAsJson(response: response);
    } else if (response.statusCode == 404) {
      throw NotFoundException();
    } else if (response.statusCode == 401 || response.statusCode == 402) {
      clearDataUser();
      return _handleResponseAsJson(response: response);
    } else if (response.statusCode == 500 ||
        response.statusCode == 307 ||
        response.statusCode == 504) {
      throw ServerErrorException();
    }
  }

  clearDataUser() {
    try {
      // Future.wait([
      //   appPref.removeData(key: AppCached.role),
      //   appPref.removeData(key: AppCached.userId),
      //   appPref.removeData(key: AppCached.token),
      // ]);

      ///  handleResponse401();
    } catch (error) {
      throw ServerErrorException();
    }
  }

  // handleResponse401() {
  //   final context = project_nameApp.appNavigatorKey.currentState!.context;
  //   return showDialog(
  //     context: context,
  //     barrierDismissible: false,
  //     builder: (_) {
  //       Future.delayed(const Duration(seconds: 3), () {
  //        if(context.mounted){
  //          context.pushAndRemoveUntilWithNamed(
  //            Routes.loginView,
  //          );
  //        }
  //       });
  //       return const CustomLoginExpiredDialog();
  //     },
  //   );
  // }

  BaseResponse _handleResponseAsJson({required Response<dynamic> response}) {
    final responseJson = jsonDecode(response.data.toString());
    return BaseResponse.fromJson(responseJson);
  }

  dynamic _handelDioError({required DioException error}) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        throw TimeOutException();
      case DioExceptionType.connectionError:
        throw NoInternetConnectionException();
      case DioExceptionType.sendTimeout:
        throw TimeOutException();
      case DioExceptionType.receiveTimeout:
        throw TimeOutException();
      case DioExceptionType.badResponse:
        if (error.response!.statusCode == 404) {
          throw NotFoundException();
        } else if (error.response!.statusCode == 401 ||
            error.response!.statusCode == 402) {
          return clearDataUser();
        } else if (error.response!.statusCode == 500 ||
            error.response!.statusCode == 307 ||
            error.response!.statusCode == 504) {
          throw ServerErrorException();
        }
      case DioExceptionType.badCertificate:
        break;
      case DioExceptionType.cancel:
        break;
      case DioExceptionType.unknown:
        if (error.type.name.contains("SocketException")) {
          throw NoInternetConnectionException();
        }
        throw UnKnownException();
    }
  }
}
