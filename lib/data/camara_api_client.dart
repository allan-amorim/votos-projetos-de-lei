import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../config.dart';
import '../models/api_page.dart';
import 'api_exceptions.dart';

class CamaraApiClient {
  CamaraApiClient({http.Client? httpClient})
    : _httpClient = httpClient ?? http.Client();

  final http.Client _httpClient;

  Future<Map<String, dynamic>> getJson(
    String path, {
    Map<String, String>? query,
  }) async {
    final uri = Uri.parse(
      '${AppConfig.apiBaseUrl}$path',
    ).replace(queryParameters: query);

    final http.Response response;
    try {
      response = await _httpClient
          .get(uri, headers: const {'Accept': 'application/json'})
          .timeout(AppConfig.requestTimeout);
    } on SocketException {
      throw const NetworkException();
    } on HttpException {
      throw const NetworkException();
    }

    switch (response.statusCode) {
      case 200:
        return jsonDecode(utf8.decode(response.bodyBytes))
            as Map<String, dynamic>;
      case 404:
        throw const NotFoundException();
      case 429:
        throw const RateLimitException();
      default:
        throw UnexpectedApiException(response.statusCode);
    }
  }

  Future<ApiPage<T>> getPage<T>(
    String path, {
    Map<String, String>? query,
    required T Function(Map<String, dynamic>) fromJson,
  }) async {
    final json = await getJson(path, query: query);
    return ApiPage<T>.fromJson(json, fromJson);
  }

  void dispose() => _httpClient.close();
}
