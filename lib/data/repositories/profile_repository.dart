import 'package:uas_mobile_lanjut/data/models/profile_model.dart';
import 'package:uas_mobile_lanjut/data/services/profile_service.dart';

class ProfileRepository{
  ProfileRepository({ProfileService? profileService}) : _profileService = profileService ?? ProfileService();

  final ProfileService _profileService;

  Future<ProfileResponseModel> getProfile() async {
    return await _profileService.getProfile();
  }
}