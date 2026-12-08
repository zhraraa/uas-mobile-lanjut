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