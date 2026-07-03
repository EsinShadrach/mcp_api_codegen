import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiClient {
  final String baseUrl;
  String? _token;

  ApiClient(this.baseUrl);

  void setToken(String token) {
    _token = token;
  }

  Map<String, String> _buildHeaders([Map<String, dynamic>? extraHeaders]) {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    if (_token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }
    if (extraHeaders != null) {
      for (final entry in extraHeaders.entries) {
        headers[entry.key] = entry.value.toString();
      }
    }
    return headers;
  }

  Future<dynamic> callRoute({
    required String path,
    String method = 'GET',
    Map<String, dynamic>? headers,
    Map<String, dynamic>? body,
    String? responseKey,
  }) async {
    final uri = Uri.parse('$baseUrl$path');
    final requestHeaders = _buildHeaders(headers);

    http.Response response;
    switch (method.toUpperCase()) {
      case 'GET':
        response = await http.get(uri, headers: requestHeaders);
      case 'POST':
        response = await http.post(
          uri,
          headers: requestHeaders,
          body: body != null ? jsonEncode(body) : null,
        );
      case 'PUT':
        response = await http.put(
          uri,
          headers: requestHeaders,
          body: body != null ? jsonEncode(body) : null,
        );
      case 'DELETE':
        response = await http.delete(uri, headers: requestHeaders);
      case 'PATCH':
        response = await http.patch(
          uri,
          headers: requestHeaders,
          body: body != null ? jsonEncode(body) : null,
        );
      default:
        throw ArgumentError('Unsupported HTTP method: $method');
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw HttpException(
        'Request failed: ${response.statusCode} ${response.reasonPhrase}',
        response.statusCode,
        response.body,
      );
    }

    final data = jsonDecode(response.body);

    if (responseKey != null) {
      return _extractByKey(data, responseKey);
    }

    return data;
  }
}

dynamic _extractByKey(dynamic data, String keyPath) {
  var current = data;
  final keys = keyPath.split('.');
  for (final key in keys) {
    if (current is Map && current.containsKey(key)) {
      current = current[key];
    } else {
      throw ArgumentError('Key path "$keyPath" not found in response');
    }
  }
  return current;
}

class HttpException implements Exception {
  final String message;
  final int statusCode;
  final String body;

  HttpException(this.message, this.statusCode, this.body);

  @override
  String toString() => message;
}
