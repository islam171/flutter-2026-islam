import 'package:course_app/core/storage/secure_store.dart';
import 'package:flutter/foundation.dart';

class AuthNotifier extends ChangeNotifier {
  AuthNotifier(this._store, {String? initialToken}) : _token = initialToken;

  final SecureStore _store;
  String? _token;
  bool loading = false;
  String? error;

  bool get isSignedIn => _token != null && _token!.isNotEmpty;

  Future<void> signIn(String email, String password) async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      await Future<void>.delayed(const Duration(milliseconds: 250));
      if (!email.contains('@') || password.length < 4) {
        error = 'Invalid credentials';
        return;
      }
      const demoToken = 'demo_jwt_token_2026';
      await _store.writeToken(demoToken);
      _token = demoToken;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    await _store.deleteToken();
    _token = null;
    notifyListeners();
  }
}
