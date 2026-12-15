import 'package:uas_mobile_lanjut/data/models/profile_model.dart';
import 'package:uas_mobile_lanjut/data/services/profile_service.dart';

class ProfileRepository{
  ProfileRepository({ProfileService? profileService}) : _profileService = profileService ?? ProfileService();

  final ProfileService _profileService;

  Future<ProfileResponseModel> getProfile() async {
    return await _profileService.getProfile();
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
  }) {
    return _profileService.updateProfile(
      fullName: fullName.trim(),
      email: email.trim(),
      phone: phone.trim(),
      gender: gender,
      birthDate: birthDate.trim(),
      address: address.trim(),
      city: city.trim(),
      province: province.trim(),
      postalCode: postalCode.trim(),
    );
  }

  Future<void> uploadAvatar({
    required List<int> fileBytes,
    required String fileName,
  }) {
    return _profileService.uploadAvatar(
      fileBytes: fileBytes,
      fileName: fileName,
    );
  }

  Future<void> deleteAvatar() {
    return _profileService.deleteAvatar();
  }
}