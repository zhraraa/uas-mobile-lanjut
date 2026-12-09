import 'package:uas_mobile_lanjut/data/models/user_model.dart';

class RegisterResponseModel {
  final bool success;
  final String message;
  final UserModel? user;
  
  const RegisterResponseModel({
    required this.success,
    required this.message,
    this.user,
  });
  
  factory RegisterResponseModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    final userRaw = data is Map<String, dynamic> ? data['user'] : null;
    
    return RegisterResponseModel(
      success: json['success'] == true,
      message: json['message']?.toString() ?? 'Registrasi berhasil',
      user: userRaw is Map<String, dynamic> ? UserModel.fromJson(userRaw) : null,
    );
  }
}

class LoginResponseModel {
  final bool success;
  final String message;
  final UserModel? user;
  final String token;
  final String tokenType;

  const LoginResponseModel({
    required this.success,
    required this.message,
    this.user,
    required this.token,
    required this.tokenType,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map<String, dynamic> ? json['data'] : null;
    final userRaw = data is Map<String, dynamic> ? data['user'] : null;
    
    return LoginResponseModel(
      success: json['success'] == true,
      message: json['message']?.toString() ?? 'Login berhasil',
      user: userRaw is Map<String, dynamic> ? UserModel.fromJson(userRaw) : null,
      token: data is Map<String, dynamic> ? (data['token']?.toString() ?? '') : '',
      tokenType: data is Map<String, dynamic> ? (data['token_type']?.toString() ?? '') : '',
    );
  }
}