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
}