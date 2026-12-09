import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;


class AuthService {
  static const String baseUrl = 'https://mola.forloop.my.id/api';

  /// Login ke API dan mengembalikan access token
  Future<dynamic> login({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse('$baseUrl/login');

    final response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'api-key': 'moL@-2026',
        'Content-Type': 'application/json'
      },
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return data;
    } else {
      throw Exception(
        data['message'] ?? 'Login gagal',
      );
    }
  }
}