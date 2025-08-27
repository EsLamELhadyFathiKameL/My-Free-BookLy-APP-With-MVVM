import 'package:dio/dio.dart';

class MyCustomAPIService {
  final String baseUrL = "https://www.googleapis.com/books/v1/volumes?";
  Future<Map<String, dynamic>> myGetRequestMethod({
    required String endPoint,
  }) async {
    var response = await Dio().get("$baseUrL$endPoint");
    return response.data;
  }
}
