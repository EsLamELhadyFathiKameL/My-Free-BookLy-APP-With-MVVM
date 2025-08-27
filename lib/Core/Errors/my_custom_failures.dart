import 'dart:io';

import 'package:dio/dio.dart';

abstract class MyCustomFaiLures {
  final String errorMessage;

  const MyCustomFaiLures(this.errorMessage);
}

class MyCustomServerFaiLures extends MyCustomFaiLures {
  MyCustomServerFaiLures(super.errorMessage);

  factory MyCustomServerFaiLures.fromDioError(DioException dioError) {
    switch (dioError.type) {
      case DioExceptionType.connectionTimeout:
        return MyCustomServerFaiLures("Connection Timeout With API Server.");
      case DioExceptionType.sendTimeout:
        return MyCustomServerFaiLures("Send Timeout With API Server.");
      case DioExceptionType.receiveTimeout:
        return MyCustomServerFaiLures("Receive Timeout With API Server.");
      case DioExceptionType.badResponse:
        if (dioError.response != null) {
          return MyCustomServerFaiLures.fromResponse(
            dioError.response!.statusCode,
            dioError.response!.data,
          );
        }
        return MyCustomServerFaiLures("Unexpected Error, PLease Try Again!.");
      case DioExceptionType.cancel:
        return MyCustomServerFaiLures("Request To API Server Was CanceLed.");
      case DioExceptionType.unknown:
        if (dioError.error is SocketException) {
          return MyCustomServerFaiLures("No Internet Connection.");
        }
        return MyCustomServerFaiLures("Unexpected Error, PLease Try Again!.");
      default:
        return MyCustomServerFaiLures(
          "Oops! There Was An Error, PLease Try Again!.",
        );
    }
  }

  factory MyCustomServerFaiLures.fromResponse(
    int? statusCode,
    dynamic response,
  ) {
    if (statusCode == 400 || statusCode == 401 || statusCode == 403) {
      return MyCustomServerFaiLures(
        response['error']['message'] ?? "Authentication Error.",
      );
    } else if (statusCode == 404) {
      return MyCustomServerFaiLures(
        "Your Request Was Not Found, PLease Try Later!.",
      );
    } else if (statusCode == 500) {
      return MyCustomServerFaiLures(
        "InternaL Server Error, PLease Try Later!.",
      );
    } else {
      return MyCustomServerFaiLures(
        "Oops! There Was An Error, PLease Try Again!.",
      );
    }
  }
}
