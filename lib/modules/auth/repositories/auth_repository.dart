// lib/modules/auth/repositories/auth_repository.dart
import '../storage/secure_token_storage.dart';

class AuthRepository {
  final TokenStorage _storage;

  AuthRepository({TokenStorage? storage})
    : _storage = storage ?? SecureTokenStorage();

  /// Salva o token após login bem-sucedido
  Future<void> saveToken(String token) => _storage.saveToken(token);

  /// Lê o token; retorna null se não existir
  Future<String?> getToken() => _storage.readToken();

  /// Remove o token (logout)
  Future<void> clearToken() => _storage.deleteToken();

  /// Conveniência para a Splash/Login decidir rota
  Future<bool> isLoggedIn() async =>
      (await _storage.readToken())?.isNotEmpty == true;
}
