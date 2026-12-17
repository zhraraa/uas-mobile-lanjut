import 'package:flutter/foundation.dart';
import 'package:uas_mobile_lanjut/data/repositories/auth_repository.dart';

class MainViewmodel extends ChangeNotifier {
  MainViewmodel({AuthRepository? authRepository})
      : _authRepository = authRepository ?? AuthRepository();

  final AuthRepository _authRepository;

  int _currentIndex = 0;
  bool _isAdmin = false;
  final Set<int> _loadedTabs = {};
  int _cartRefreshTick = 0;
  

  int get currentIndex => _currentIndex;
  bool get isAdmin => _isAdmin;
  bool isTabLoaded(int index) => _loadedTabs.contains(index);
  int get cartRefreshTick => _cartRefreshTick;

  Future<void> init(int initialIndex) async {
    _currentIndex = initialIndex;
    _loadedTabs.add(initialIndex);
    _isAdmin = await _authRepository.isAdmin();
    notifyListeners();
  }

  void setTab(int index) {
    if (_currentIndex == index) return;

    final isCartAlreadyLoaded = _loadedTabs.contains(1);

    _currentIndex = index;
    _loadedTabs.add(index);

    if (index == 1 && isCartAlreadyLoaded) {
      _cartRefreshTick++;
    }

    notifyListeners();
  }
}