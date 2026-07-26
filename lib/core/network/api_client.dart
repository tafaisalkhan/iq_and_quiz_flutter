import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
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
    // Intercept mock API calls to simulate fetching JSON from an API
    if (baseUrl.contains('api.interviewprep.com')) {
      return await _simulateMockApiCall(path);
    }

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

  /// Simulates a backend API call by loading local JSON assets with network latency
  Future<dynamic> _simulateMockApiCall(String path) async {
    final uri = Uri.parse(path);
    
    // Simulate network delay (1.5 seconds)
    await Future.delayed(const Duration(milliseconds: 1500));

    final String jsonString = await rootBundle.loadString('assets/data/questions.json');
    final List<dynamic> allQuestions = json.decode(jsonString);

    final pathSegments = uri.pathSegments;

    // Fetch single question by ID: /questions/iq_1
    if (pathSegments.length == 2 && pathSegments[0] == 'questions') {
      final id = pathSegments[1];
      final question = allQuestions.firstWhere(
        (q) => q['id'] == id,
        orElse: () => throw Exception('Question not found'),
      );
      return question;
    }

    // Fetch paginated questions list for a category: /questions?category=iq&page=1&limit=4
    if (pathSegments.length == 1 && pathSegments[0] == 'questions') {
      final category = uri.queryParameters['category'];
      final page = int.tryParse(uri.queryParameters['page'] ?? '') ?? 1;
      final limit = int.tryParse(uri.queryParameters['limit'] ?? '') ?? 4;

      final categoryQuestions = allQuestions
          .where((q) => q['category'] == category)
          .toList();

      final startIndex = (page - 1) * limit;
      if (startIndex >= categoryQuestions.length) {
        return {'data': []}; // Return empty list structure
      }

      final endIndex = (startIndex + limit) > categoryQuestions.length
          ? categoryQuestions.length
          : (startIndex + limit);

      final paginatedList = categoryQuestions.sublist(startIndex, endIndex);
      return {'data': paginatedList};
    }

    throw Exception('Mock API Endpoint not found: $path');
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
