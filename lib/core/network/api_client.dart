import 'dart:convert';
import 'package:http/http.dart' as http;
import 'endpoints.dart';
import 'exceptions.dart';

class ApiClient {
  Future<Map<String, dynamic>> post(String endpoint, Map<String, dynamic> body) async {
    final uri = Uri.parse(Endpoints.baseUrl + endpoint);

    final response = await http.post(
      uri,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    } else {
      throw ApiException(response.body);
    }
  }
}
