// lib/Services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mytravaly_flutter_task/Models/hotel_model.dart';

class ApiService {
  static const String _baseUrl =
      "https://api.mytravaly.com/"; // ✅ remove /public/v1
  static const String _authToken = "71523fdd8d26f585315b4233e39d9263";

  final Map<String, String> _headers = {
    'Content-Type': 'application/json',
    'Authorization': 'Bearer $_authToken',
  };

  /// Try multiple fallback endpoints until one works
  Future<List<Hotel>> fetchHotels() async {
    final endpoints = [
      "api/hotels",
      "api/hotel-list",
      "api/public/hotels",
      "api/v1/hotels",
      "v1/hotels",
      "hotels",
    ];

    for (final path in endpoints) {
      final uri = Uri.parse("$_baseUrl$path");
      print("Trying endpoint: $uri");
      final response = await http.get(uri, headers: _headers);
      print("→ Response ${response.statusCode}");

      if (response.statusCode == 200) {
        final body = json.decode(response.body);
        final List<dynamic> data = (body['data'] ??
            body['hotels'] ??
            body['results'] ??
            []) as List<dynamic>;
        return data.map((e) => Hotel.fromJson(e)).toList();
      }
    }

    throw Exception(
        "❌ All endpoints failed (404). Please check MyTravaly API path.");
  }

  /// Search hotels
  Future<List<Hotel>> searchHotels({
    required String query,
    int page = 1, // ✅ added for pagination
  }) async {
    final encoded = Uri.encodeQueryComponent(query);
    final endpoints = [
      "api/search-hotels?query=$encoded&page=$page",
      "api/hotels/search?query=$encoded&page=$page",
      "hotels/search?query=$encoded&page=$page",
    ];

    for (final path in endpoints) {
      final uri = Uri.parse("$_baseUrl$path");
      print("Trying search endpoint: $uri");
      final response = await http.get(uri, headers: _headers);
      print("→ Response ${response.statusCode}");

      if (response.statusCode == 200) {
        final body = json.decode(response.body);
        final List<dynamic> data = (body['data'] ??
            body['hotels'] ??
            body['results'] ??
            []) as List<dynamic>;
        return data.map((e) => Hotel.fromJson(e)).toList();
      }
    }

    throw Exception("Search endpoints all failed (404).");
  }
}
