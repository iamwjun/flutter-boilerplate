import 'package:boilerplate/core/network/api_client.dart';
import 'package:boilerplate/features/user/data/user_info.dart';
import 'package:flutter/foundation.dart';

class AuthController extends ChangeNotifier {
  AuthController({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient() {
    _apiClient.onUnauthorized = _handleUnauthorized;
  }

  final ApiClient _apiClient;

  String? _token;
  UserInfo? _currentUser;
  bool _isBusy = false;

  bool get isAuthenticated => _token != null;
  bool get isBusy => _isBusy;
  UserInfo? get currentUser => _currentUser;

  Future<void> login({required String phone, required String code}) async {
    _setBusy(true);
    try {
      final token = await _apiClient.login(phone: phone, code: code);
      _apiClient.authToken = token;
      final user = await _apiClient.fetchUserInfo();
      _token = token;
      _currentUser = user;
      notifyListeners();
    } catch (_) {
      if (_token == null) {
        _apiClient.authToken = null;
      }
      rethrow;
    } finally {
      _setBusy(false);
    }
  }

  Future<void> refreshUserInfo() async {
    if (!isAuthenticated) {
      return;
    }

    _currentUser = await _apiClient.fetchUserInfo();
    notifyListeners();
  }

  void logout() {
    _clearSession();
  }

  void _handleUnauthorized() {
    _clearSession();
  }

  void _clearSession() {
    _token = null;
    _currentUser = null;
    _apiClient.authToken = null;
    notifyListeners();
  }

  void _setBusy(bool value) {
    if (_isBusy == value) {
      return;
    }

    _isBusy = value;
    notifyListeners();
  }

  @override
  void dispose() {
    _apiClient.close();
    super.dispose();
  }
}
