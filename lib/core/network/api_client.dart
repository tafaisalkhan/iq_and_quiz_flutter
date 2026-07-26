import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_exception.dart';

class ApiClient {
  final http.Client _client;
  final String baseUrl;

  ApiClient({
    http.Client? client,
    this.baseUrl = 'https://api.interviewprep.com', // Place-holder API URL
  }) : _client = client ?? http.Client();

  /// Generic GET request wrapper
  Future<dynamic> get(String path) async {
    try {
      final uri = Uri.parse('$baseUrl$path');
      final response = await _client.get(
        uri,
        headers: {'Content-Type': 'application/json'},
      );
      return _processResponse(response);
    } on http.ClientException {
      throw NetworkException('Unable to reach server. Check connection.');
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException('An unexpected network error occurred: $e');
    }
  }

  /// Process HTTP Response and map to correct ApiException
  dynamic _processResponse(http.Response response) {
    final statusCode = response.statusCode;
    
    if (statusCode >= 200 && statusCode < 300) {
      if (response.body.isEmpty) return null;
      try {
        return json.decode(response.body);
      } catch (e) {
        throw ApiException('Failed to parse response body as JSON');
      }
    }
    
    switch (statusCode) {
      case 400:
        throw BadRequestException('Bad request parameters.', statusCode);
      case 401:
      case 403:
        throw UnauthorizedException('Unauthorized access.', statusCode);
      case 404:
        throw BadRequestException('Resource not found.', statusCode);
      default:
        if (statusCode >= 500) {
          throw ServerException('Server error: Internal error.', statusCode);
        } else {
          throw ApiException('Error occurred with Status Code: $statusCode', statusCode);
        }
    }
  }
}
