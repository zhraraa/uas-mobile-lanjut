import 'package:uas_mobile_lanjut/core/constants/api_constants.dart';
import 'package:uas_mobile_lanjut/core/network/api_client.dart';
import 'package:uas_mobile_lanjut/data/models/profile_model.dart';


class ProfileService {
  ProfileService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();
  
  final ApiClient _apiClient;

  Future<ProfileResponseModel> getProfile() async {
    final response = await _apiClient.get(
      ApiConstants.profile
    );

    return ProfileResponseModel.fromJson(response);
  }

  Future<ProfileResponseModel> updateProfile({
    required String fullName,
    required String email,
    required String phone,
    required String gender,
    required String birthDate,
    required String address,
    required String city,
    required String province,
    required String postalCode,
  }) async {
    final response = await _apiClient.put(
      ApiConstants.profile,
      body: {
        'name': fullName,
        'email': email,
        'phone': phone,
        'full_name': fullName,
        'gender': gender,
        'birth_date': birthDate,
        'address': address,
        'city': city,
        'province': province,
        'postal_code': postalCode,
      },
    );

    return ProfileResponseModel.fromJson(response);
  }

  Future<void> uploadAvatar({
    required List<int> fileBytes,
    required String fileName,
  }) async {
    await _apiClient.postMultipart(
      ApiConstants.profileAvatar,
      fileField: 'avatar', 
      fileBytes: fileBytes,
      fileName: fileName,
    );
  }

  Future<void> deleteAvatar() async {
    await _apiClient.delete(ApiConstants.profileAvatar);
  }

  
}