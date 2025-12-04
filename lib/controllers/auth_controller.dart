import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthController extends ChangeNotifier {
  final AuthService _service;

  AuthController(this._service) {
    init();
  }

  UserModel? _user;
  bool _loading = false;
  String? _error;

  UserModel? get user => _user;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> init() async {
    await _service.init();
  }

  void _setLoading(bool v) {
    _loading = v;
    notifyListeners();
  }

  void _setError(String? msg) {
    _error = msg;
    notifyListeners();
  }

  Future<bool> signInWithEmail(String email, String password) async {
    _setLoading(true);
    _setError(null);
    final u = await _service.signInWithEmail(email, password);
    _setLoading(false);
    if (u == null) {
      _setError('Credenciais inválidas');
      return false;
    }
    _user = u;
    notifyListeners();
    return true;
  }

  Future<bool> signInWithGoogle() async {
    _setLoading(true);
    _setError(null);
    final u = await _service.signInWithGoogle();
    _setLoading(false);
    if (u == null) {
      _setError('Login Google cancelado ou falhou');
      return false;
    }
    _user = u;
    notifyListeners();
    return true;
  }

  Future<bool> signInWithFacebook() async {
    _setLoading(true);
    _setError(null);
    final u = await _service.signInWithFacebook();
    _setLoading(false);
    if (u == null) {
      _setError('Login Facebook cancelado ou falhou');
      return false;
    }
    _user = u;
    notifyListeners();
    return true;
  }

  Future<void> signOut() async {
    _setLoading(true);
    await _service.signOut();
    _user = null;
    _setLoading(false);
    notifyListeners();
  }
}
