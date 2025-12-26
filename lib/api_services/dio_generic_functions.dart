import 'dart:async';
import 'dart:developer';
import 'package:dio/dio.dart';
import 'api_end_points_and_parameters.dart';
import 'api_strings.dart';
import 'api_urls_and_keys.dart';

var TAG = "DioGenericFunctions.dart";

int apiTimeOutDurationSec = 3000;

class ApisTypes {
  String GET = "GET";
  String POST = "POST";
  String PUT = "PUT";
  String DELETE = "DELETE";
}

class ApisContentTypes {
  // for normal data
  var contentTypeAppJson = {"Content-Type": "application/json"};

  // for images & normal data normally with the post request
  var contentTypeMultipartFD = {"Content-Type": "multipart/form-data"};
}

class DioApisGenericFunctions {
  static ApisTypes apisTypes = ApisTypes();
  static ApisContentTypes apisContentTypes = ApisContentTypes();
  static ApisEndPoints apisEndPoints = ApisEndPoints();
  static ApisParameters apisParameters = ApisParameters();

  DioApisGenericFunctions._();

  // Timeout duration for API calls
  static int timeOutDuration = apiTimeOutDurationSec; // in seconds

  static final DioApisGenericFunctions dataApiServiceInstance =
      DioApisGenericFunctions._();

  static DioApisGenericFunctions get instance => dataApiServiceInstance;

  final Dio dio = Dio(
    BaseOptions(
      connectTimeout: Duration(seconds: timeOutDuration), // in milliseconds
      receiveTimeout: Duration(seconds: timeOutDuration), // in milliseconds
    ),
  );

  // GET request
  Future<dynamic> get({
    String? apiUrl,
    Map<String, dynamic> queryParameters = const {},
    String? bearer,
    CancelToken? cancelToken,
    bool? showInternetConnectionErrorPopup,
  }) async {
    final uri = "${apiUrl}";

    try {
      dio.options.headers = {
        "Authorization": "Bearer ${bearer}",
        'X-TIMEZONE': AppApiUrlsAndKeys.instance.xTimezone,
        'x-access-token': AppApiUrlsAndKeys.instance.xAccessToken,
        'x-lat-lng': "",
      };
      dio.options.headers.addAll(apisContentTypes.contentTypeAppJson);

      final response = await dio.get(uri,
          queryParameters: queryParameters, cancelToken: cancelToken);

      return processResponse(response);
    } on DioException catch (e) {
      if (e.toString() != "null" && e != "") {
        handleDioError(e, uri,
            showInternetConnectionErrorPopup: showInternetConnectionErrorPopup);
      }
    } catch (e) {
      log("Unexpected error: $e");
      if (e.toString() != "null" && e != "") {
        throw FetchDataException(
            "${ApiStrings.instance.anUnexpectedErrorOccurred()}", uri);
      }
    }
  }

  // POST request
  Future<dynamic> post({
    String? apiUrl,
    Map<String, dynamic> queryParameters = const {},
    dynamic body = const {},
    String? bearer,
    CancelToken? cancelToken,
    bool? showInternetConnectionErrorPopup,
  }) async {
    final uri = "${apiUrl}";

    try {
      dio.options.headers = {
        "Authorization": "Bearer ${bearer}",
        'X-TIMEZONE': AppApiUrlsAndKeys.instance.xTimezone,
        'x-access-token': AppApiUrlsAndKeys.instance.xAccessToken,
        'x-lat-lng': "",
      };
      dio.options.headers.addAll(apisContentTypes.contentTypeAppJson);

      final response = await dio.post(uri,
          data: body,
          queryParameters: queryParameters,
          cancelToken: cancelToken);

      return processResponse(response);
    } on DioException catch (e) {
      if (e.toString() != "null" && e != "") {
        handleDioError(e, uri,
            showInternetConnectionErrorPopup: showInternetConnectionErrorPopup);
      }
    } catch (e) {
      log("Unexpected error: $e");
      if (e.toString() != "null" && e != "") {
        throw FetchDataException(
            "${ApiStrings.instance.anUnexpectedErrorOccurred()}", uri);
      }
    }
  }

  // Multipart POST request
  Future<dynamic> multiPartPost({
    String? apiUrl,
    Map<String, dynamic> queryParameters = const {},
    FormData? bodyFormData,
    List<String>? fileFieldNameList,
    List<String>? filePathList,
    String? bearer,
    CancelToken? cancelToken,
    bool? showInternetConnectionErrorPopup,
  }) async {
    final uri = "${apiUrl}";

    try {
      dio.options.headers = {
        "Authorization": "Bearer ${bearer}",
        'X-TIMEZONE': AppApiUrlsAndKeys.instance.xTimezone,
        'x-access-token': AppApiUrlsAndKeys.instance.xAccessToken,
        'x-lat-lng': "",
      };
      dio.options.headers.addAll(apisContentTypes.contentTypeMultipartFD);

      var formData = bodyFormData;

      // Add multiple image files against multiple field names
      if (filePathList != null && filePathList.isNotEmpty) {
        for (int i = 0; i < filePathList.length; i++) {
          final fieldName = "${fileFieldNameList?[i]}";
          formData?.files.add(
            MapEntry(
              fieldName,
              await MultipartFile.fromFile(filePathList[i]),
            ),
          );
        }
      }

      // // Add multiple image files as a list against same field name
      // if (filePathList != null && filePathList != []) {
      //   for (String file in filePathList) {
      //     formData?.files.add(
      //       MapEntry(
      //         "image[]", // Single field name for all images
      //         await MultipartFile.fromFile(file),
      //       ),
      //     );
      //   }
      // }

      final response =
          await dio.post(uri, data: formData, cancelToken: cancelToken);

      return processResponse(response);
    } on DioException catch (e) {
      if (e.toString() != "null" && e != "") {
        handleDioError(e, uri,
            showInternetConnectionErrorPopup: showInternetConnectionErrorPopup);
      }
    } catch (e) {
      log("Unexpected error: $e");
      if (e.toString() != "null" && e != "") {
        throw FetchDataException(
            "${ApiStrings.instance.anUnexpectedErrorOccurred()}", uri);
      }
    }
  }

  // Helper method to process response
  dynamic processResponse(Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
      case 422:
        return response.data;
      case 400:
        throw BadRequestException(
          response.data.toString(),
          response.requestOptions.path,
        );
      case 401:
        return response.data;
      case 403:
        throw UnAuthorizedException(
          response.data.toString(),
          response.requestOptions.path,
        );
      case 500:
      default:
        throw FetchDataException(
          '"${ApiStrings.instance.errorOccurredWithCode()}" : ${response.statusCode}',
          response.requestOptions.path,
        );
    }
  }

  // Handle Dio errors
  void handleDioError(DioException e, String uri,
      {bool? showInternetConnectionErrorPopup}) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        log("Connection timeout: ${e.message}");
        throw FetchDataException(
            "${ApiStrings.instance.requestTimedOutPleaseTryAgain()}", uri);

      case DioExceptionType.receiveTimeout:
        log("Receive timeout: ${e.message}");
        throw FetchDataException(
            "${ApiStrings.instance.serverTookTooLongToRespond()}", uri);

      case DioExceptionType.sendTimeout:
        log("Send timeout: ${e.message}");
        throw FetchDataException(
            "${ApiStrings.instance.requestTookTooLongToSend()}", uri);

      case DioExceptionType.connectionError:
        log("Connection error: ${e.message}");
        if (showInternetConnectionErrorPopup ?? true)
          throw FetchDataException(
              "${ApiStrings.instance.noInternetConnection()}", uri);

      case DioExceptionType.badResponse:
        log("Bad response: ${e.response?.statusCode}");
        throw BadRequestException(
            e.response?.data.toString() ??
                "${ApiStrings.instance.badResponseFromServer()}",
            uri);

      case DioExceptionType.cancel:
        log("Request canceled: ${e.message}");
      // throw FetchDataException("${ApiStrings.instance.requestWasCanceled()}", uri);

      case DioExceptionType.unknown:
      default:
        log("Unknown e.error: ${e.error}");
        log("Unknown e.message: ${e.message}");
        // Unknown e.message: null
        if (e.toString() != "null" && e != "") {
          throw FetchDataException(
              "${ApiStrings.instance.anUnexpectedErrorOccurred()}", uri);
        }
    }
  }
}

class ApiExceptions implements Exception {
  final String? message;
  final String? prefix;
  final String? url;

  ApiExceptions([this.message, this.prefix, this.url]);
}

class BadRequestException extends ApiExceptions {
  BadRequestException([String? message, String? url])
      : super(message, "${ApiStrings.instance.badRequest()}", url);
}

class FetchDataException extends ApiExceptions {
  FetchDataException([String? message, String? url])
      : super(message, "${ApiStrings.instance.unableToProcess()}", url);
}

class ApiNotRespondingException extends ApiExceptions {
  ApiNotRespondingException([String? message, String? url])
      : super(message, "${ApiStrings.instance.apiNotRespondedInTime()}", url);
}

class UnAuthorizedException extends ApiExceptions {
  UnAuthorizedException([String? message, String? url])
      : super(message, "${ApiStrings.instance.unAuthorizedRequest()}", url);
}
