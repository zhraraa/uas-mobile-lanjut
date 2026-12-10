import 'package:flutter/foundation.dart';
import 'package:uas_mobile_lanjut/core/network/api_exception.dart';
import 'package:uas_mobile_lanjut/core/state/view_state.dart';
import 'package:uas_mobile_lanjut/data/models/profile_model.dart';
import 'package:uas_mobile_lanjut/data/models/user_model.dart';
import 'package:uas_mobile_lanjut/data/repositories/profile_repository.dart';

class ProfileViewmodel extends ChangeNotifier{
  ProfileViewmodel({ProfileRepository? repository}) : _repository = repository ?? ProfileRepository();

  final ProfileRepository _repository;
  
  ViewState _state = ViewState.initial;
  String? _errorMessage;
  ProfileResponseModel? _result;

  ViewState get state => _state;
  String? get errorMessage => _errorMessage;
  ProfileResponseModel? get result => _result;
  UserModel? get user => _result?.user;
  ProfileModel? get profile => _result?.profile;
  bool get isLoading => _state == ViewState.loading;

  Future<void> getProfile() async {
    if(isLoading) return;

    _state = ViewState.loading;
    _errorMessage = null;
    notifyListeners();

  try{
    _result = await _repository.getProfile();
    _state = ViewState.success;
  } on ApiException catch(e){
    _errorMessage = e.message;
    _state = ViewState.error;
  }catch(e){
    _errorMessage = 'Terjadi kesalahan tak terduga. Silahkan coba lagi.';
    _state = ViewState.error;
  } finally {
    notifyListeners();
  }

  }
  
}