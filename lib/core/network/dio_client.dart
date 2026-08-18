import 'dart:io';
import 'package:dio/dio.dart';
import 'package:riverpod_mvvm/core/constants/api_constants.dart';

class DioClient extends DioMixin implements Dio {

  static dynamic dioConfig() {
    const language = 'en';

    final headers = {
      // 'Authorization': _hardcodedToken,
      'Accept': 'application/json',
      'Accept-Language': language,
      'X-Type': 'doctor',
    };

    final Dio dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
        followRedirects: true,
        headers: headers,
        contentType: 'application/json',
      ),
    );

    return dio;
  }

  static dynamic dioFileConfig() {
    const language = 'en';

    final headers = {
      // 'Authorization': _hardcodedToken,
      'Accept': 'application/json',
      'Accept-Language': language,
    };

    final Dio dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
        followRedirects: true,
        headers: headers,
        contentType: 'multipart/form-data',
      ),
    );

    return dio;
  }

  static dynamic dioClose() {
    final Dio dio = Dio();
    dio.close(force: true);
  }

  static dynamic errorHandling(DioException e) {
    if (e.type == DioExceptionType.badResponse) {
      return DioExceptionType.badResponse;
    }
    if (e.type == DioExceptionType.connectionTimeout) {
      return 'Please check your internet connection';
    }
    if (e.type == DioExceptionType.receiveTimeout) {
      return 'Unable to connect to the server';
    }
    if (e.type == DioExceptionType.badCertificate) {
      return 'Unauthorized access';
    }
    if (e.type == DioExceptionType.unknown) {
      return 'Something went wrong';
    }
    if (e.type == DioExceptionType.cancel) {
      return 'Something went wrong';
    }
  }

  static List<dynamic>? listOfMultiPart(List<File> file) {
    final List<dynamic> multiPartValues = [];
    for (File element in file) {
      multiPartValues.add(
        MultipartFile.fromFile(element.path),
      );
    }
    return multiPartValues;
  }
}
