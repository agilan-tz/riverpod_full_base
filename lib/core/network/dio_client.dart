import 'dart:io';
import 'package:dio/dio.dart';
import 'package:riverpod_mvvm/core/constants/api_constants.dart';

class DioClient extends DioMixin implements Dio {
  // 🔒 Hardcoded token
  static const String _hardcodedToken =
      "Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIxIiwianRpIjoiMWFhODQ1NjFlODQ1MjBmNjliYmZmZTg3OGY0NzIwMGNjYTVmMTkyNDcwZDlkM2Y4MDVjYmUwY2MyMTMyYmNlNzA1YTEwZDhkOWU1YmMyMWEiLCJpYXQiOjE3NjEzOTE4NjMuMDI5NTYyLCJuYmYiOjE3NjEzOTE4NjMuMDI5NTY1LCJleHAiOjE3NzcxMTY2NjMuMDI2NzU0LCJzdWIiOiI3OCIsInNjb3BlcyI6WyJwcm92aWRlciJdfQ.jz2Z0G60nkey6jUB8EPMUddPR8VjoWVbOVUKckH4hMxgOVkqia-pXRLdX2a5GxpdxjlYYoz8J9pvylsOvy0vKRU53gCQlvfEfbrv6c0KFz7th7VFOrkTHdZzxRJNEfaN7IoeGzjRcgNVuS3L8z1CXqqvDkdXLzy4-sRbss7vMVDrgm8WKnvKr6QLiQchMcu62Q7NQka4kUWIZ4NIG1ZtV-ObiG56MqjF7RNpn9m1VSEsu3ABd-ae8Z2Hp5fQ-QjacJsj8TQRSiEpuXcYSu-RCaiWRR698LUTU3QhPFLQRo1pQd5keVCYgKfFOOCky-NLnRwQ5sP1OYT0-Fy7MLgx5IzC9aCHTL-g_6cA0tBh5f0TvCNdNCUHKkC8LUWOh7XO9mVNubAVZjQ5IFNEoqLuKiOGS9gGZdOdbFmns8mOiYYgLm7fuBJNQVopHUFTpRW2ChVvRZhRnu-2qH_OTzKWG8W8qtmvR-bLUG6kcleu6iU-DduUxwnG0_4J9EqwTEQZJGO7QUR4Fs-MT9US4_oiNIvi3WJQXPSOO80tG8U0PGUsx_e8tUsLEG_0WNzwyUmSGXKsWnFCVJ0tjTBPfrSi4LB1uVmop6QhLWqkhJNAUC3ZhX8_ssT2J_DpvlNHfDxnHtFvthHKZxRBgnDobvRuVhyPT53LeNtfL5UdFlbcDV0";

  static dynamic dioConfig() {
    const language = 'en';

    final headers = {
      'Authorization': _hardcodedToken,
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
      'Authorization': _hardcodedToken,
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
