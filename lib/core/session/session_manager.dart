import 'dart:async';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/data/models/parent_model.dart';

class SessionManager {
  SessionManager(this._prefs);

  final SharedPreferences _prefs;

  static const _tokenKey = 'auth_token';
  static const _parentIdKey = 'parent_id';
  static const _parentKey = 'parent_data';

  final StreamController<void> _sessionExpiredController =
      StreamController<void>.broadcast();

  //to make them go to the login page when session expired ;
  Stream<void> get onSessionExpired => _sessionExpiredController.stream;

  String? get token => _prefs.getString(_tokenKey);
  String? get parentId => _prefs.getString(_parentIdKey);

  bool get isLoggedIn => token != null && token!.isNotEmpty;

  Future<void> saveSession({
    required String token,
    required String parentId,
    required ParentModel parent,
  }) async {
    await _prefs.setString(_tokenKey, token);
    await _prefs.setString(_parentIdKey, parentId);
    await _prefs.setString(_parentKey, jsonEncode(parent.toJson()));
  }

  //rather than the refresh token approach, we just log the user out and force him to login again
  //called from DioClient when the backend returns 401, which means the session has expired
  Future<void> forceLogoutDueToSessionExpiry() async {
    await clearSession();
    _sessionExpiredController.add(null);
  }

  Future<void> clearSession() async {
    await _prefs.remove(_tokenKey);
    await _prefs.remove(_parentIdKey);
    await _prefs.remove(_parentKey);
  }

  ParentModel? getSavedParent() {
    final json = _prefs.getString(_parentKey);
    if (json == null) return null;
    try {
      return ParentModel.fromJson(jsonDecode(json));
    } catch (_) {
      return null;
    }
  }

  void dispose() => _sessionExpiredController.close();
}
