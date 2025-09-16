import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'auth_service.dart';

class ApiService extends ChangeNotifier {
  static const String baseUrl = 'http://localhost:8080/api';
  
  Future<Map<String, String>> _getHeaders(AuthService authService) async {
    final token = authService.token;
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  // Teachers
  Future<List<dynamic>> getTeachers(AuthService authService) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/teachers'),
        headers: await _getHeaders(authService),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      throw Exception('Failed to load teachers');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<Map<String, dynamic>> getTeacher(AuthService authService, int id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/teachers/$id'),
        headers: await _getHeaders(authService),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      throw Exception('Failed to load teacher');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // Courses
  Future<List<dynamic>> getCourses(AuthService authService) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/courses'),
        headers: await _getHeaders(authService),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      throw Exception('Failed to load courses');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<List<dynamic>> getCourseLessons(AuthService authService, int courseId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/courses/$courseId/lessons'),
        headers: await _getHeaders(authService),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      throw Exception('Failed to load lessons');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // Bookings
  Future<List<dynamic>> getBookings(AuthService authService) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/bookings'),
        headers: await _getHeaders(authService),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      throw Exception('Failed to load bookings');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<void> cancelBooking(AuthService authService, int bookingId) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/bookings/$bookingId/cancel'),
        headers: await _getHeaders(authService),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to cancel booking');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // Progress
  Future<List<dynamic>> getStudentProgress(AuthService authService) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/student/progress'),
        headers: await _getHeaders(authService),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      throw Exception('Failed to load student progress');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<Map<String, dynamic>> getAvailableSlots(AuthService authService, String teacherId, String date) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/bookings/available-slots/$teacherId?date=$date'),
        headers: await _getHeaders(authService),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      throw Exception('Failed to load available slots');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<Map<String, dynamic>> createBooking(AuthService authService, Map<String, dynamic> bookingData) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/bookings/create'),
        headers: await _getHeaders(authService),
        body: jsonEncode(bookingData),
      );

      if (response.statusCode == 201) {
        return jsonDecode(response.body);
      }
      throw Exception('Failed to create booking');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<Map<String, dynamic>> completeLesson(
    AuthService authService,
    Map<String, dynamic> progressData,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/progress/lesson-complete'),
        headers: await _getHeaders(authService),
        body: jsonEncode(progressData),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      throw Exception('Failed to complete lesson');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // Notifications
  Future<List<dynamic>> getNotifications(AuthService authService) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/notifications'),
        headers: await _getHeaders(authService),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      throw Exception('Failed to load notifications');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<void> markNotificationRead(AuthService authService, int notificationId) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/notifications/$notificationId/read'),
        headers: await _getHeaders(authService),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to mark notification as read');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}
