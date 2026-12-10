import 'package:uas_mobile_lanjut/data/models/user_model.dart';

class ProfileModel {
  final int id;
  final int userId;
  final String? fullName;
  final String? gender;
  final String? birthDate;
  final String? avatar;
  final String? address;
  final String? city;
  final String? province;
  final String? postalCode;

  const ProfileModel({
    required this.id,
    required this.userId,
    this.fullName,
    this.gender,
    this.birthDate,
    this.avatar,
    this.address,
    this.city,
    this.province,
    this.postalCode,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'] ?? 0,
      userId: json['user_id'] ?? 0,
      fullName: json['full_name']?.toString(),
      gender: json['gender']?.toString(),
      birthDate: json['birth_date']?.toString(),
      avatar: json['avatar']?.toString(),
      address: json['address']?.toString(),
      city: json['city']?.toString(),
      province: json['province']?.toString(),
      postalCode: json['postal_code']?.toString(),
    );
  }
}

class ProfileResponseModel {
  final bool success;
  final String message;
  final UserModel? user;
  final ProfileModel? profile;

  const ProfileResponseModel({
    required this.success,
    required this.message,
    this.user,
    this.profile,
  });

  factory ProfileResponseModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map<String, dynamic> ? json['data'] : null;
    final userRaw = data is Map<String, dynamic> ? data['user'] : null;
    final profileRaw = data is Map<String, dynamic> ? data['profile'] : null;

    return ProfileResponseModel(
      success: json['success'] == true,
      message: json['message']?.toString() ?? 'Profil berhasil diambil',
      user: userRaw is Map<String, dynamic> ? UserModel.fromJson(userRaw) : null,
      profile: profileRaw is Map<String, dynamic> ? ProfileModel.fromJson(profileRaw) : null,
    );
  }
}