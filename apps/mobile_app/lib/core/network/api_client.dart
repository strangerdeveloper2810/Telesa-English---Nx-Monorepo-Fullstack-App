import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';
import '../errors/failures.dart';

class ApiClient {
  static const String _baseUrl = AppConstants.baseUrl;
  
  static Future<Map<String, dynamic>> get(String endpoint) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl$endpoint'),
        headers: _getHeaders(),
      );
      
      return _handleResponse(response);
    } on SocketException {
      throw const NetworkFailure('No internet connection');
    } catch (e) {
      throw ServerFailure('Request failed: $e');
    }
  }
  
  static Future<Map<String, dynamic>> post(String endpoint, Map<String, dynamic> body) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl$endpoint'),
        headers: _getHeaders(),
        body: jsonEncode(body),
      );
      
      return _handleResponse(response);
    } on SocketException {
      throw const NetworkFailure('No internet connection');
    } catch (e) {
      throw ServerFailure('Request failed: $e');
    }
  }
  
  static Future<Map<String, dynamic>> put(String endpoint, Map<String, dynamic> body) async {
    try {
      final response = await http.put(
        Uri.parse('$_baseUrl$endpoint'),
        headers: _getHeaders(),
        body: jsonEncode(body),
      );
      
      return _handleResponse(response);
    } on SocketException {
      throw const NetworkFailure('No internet connection');
    } catch (e) {
      throw ServerFailure('Request failed: $e');
    }
  }
  
  static Future<Map<String, dynamic>> delete(String endpoint) async {
    try {
      final response = await http.delete(
        Uri.parse('$_baseUrl$endpoint'),
        headers: _getHeaders(),
      );
      
      return _handleResponse(response);
    } on SocketException {
      throw const NetworkFailure('No internet connection');
    } catch (e) {
      throw ServerFailure('Request failed: $e');
    }
  }
  
  static Map<String, String> _getHeaders() {
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
  }
  
  static Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    } else if (response.statusCode == 401) {
      throw const AuthFailure('Unauthorized');
    } else if (response.statusCode >= 500) {
      throw const ServerFailure('Server error');
    } else {
      throw ServerFailure('Request failed with status: ${response.statusCode}');
    }
  }
}
