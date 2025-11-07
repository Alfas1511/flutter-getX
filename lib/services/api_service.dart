import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';

class ApiService {
  final storage = GetStorage();

  Future<Map<String, dynamic>> postRequest(
    String endpoint,
    Map<String, dynamic> body, {
    bool useAuth = false,
  }) async {
    final headers = {
      'Content-Type': 'application/json',
      if (useAuth) 'Authorization': 'Bearer ${storage.read('token')}',
    };

    final response = await http.post(
      Uri.parse(endpoint),
      headers: headers,
      body: jsonEncode(body),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Error ${response.statusCode}: ${response.body}');
    }
  }

  Future<Map<String, dynamic>> getRequest(
    String endpoint, {
    bool useAuth = false,
  }) async {
    final headers = {
      'Content-Type': 'application/json',
      if (useAuth) 'Authorization': 'Bearer ${storage.read('token')}',
    };

    final response = await http.get(Uri.parse(endpoint), headers: headers);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Error ${response.statusCode}: ${response.body}');
    }
  }
}
