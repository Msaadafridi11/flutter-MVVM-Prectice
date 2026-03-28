import 'dart:convert';
import 'dart:io';
import 'package:flutter_mvvm/Data/Network/BaseApiService.dart';
import 'package:flutter_mvvm/Data/app_exceptions.dart';
import 'package:http/http.dart' as http;

class Networkapiservice extends Baseapiservice {

  @override
  Future getGetApiResponse(String url) async {

    dynamic jsonResponse;

    try {

      final response = await http
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 10));

      jsonResponse = returnResponse(response);

    } on SocketException {
      throw FetchDataException("No internet connection");
    }

    return jsonResponse;
  }

  @override
  Future getPostApiResponse(String url, dynamic data) async {

    dynamic jsonResponse;

    try {

      final response = await http.post(
        Uri.parse(url),
        body: data,
      ).timeout(const Duration(seconds: 10));

      jsonResponse = returnResponse(response);

    } on SocketException {
      throw FetchDataException("No internet connection");
    }

    return jsonResponse;
  }

  dynamic returnResponse(http.Response response) {

    switch (response.statusCode) {

      case 200:
        return jsonDecode(response.body);

      case 400:
        throw BadRequestException(response.body.toString());

      case 401:
      case 403:
        throw UnauthorisedException(response.body.toString());

      case 404:
        throw FetchDataException("Page not found");

      case 500:
      default:
        throw FetchDataException(
          "Error occurred while communicating with server. Status Code: ${response.statusCode}",
        );
    }
  }
}