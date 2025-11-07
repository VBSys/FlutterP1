// lib/core/constants/env.dart

class Env {
  /// URL base da API pública
  static const String baseUrl = 'https://dummyjson.com';

  /// Endpoints principais
  static const String loginEndpoint = '/auth/login';

  // Exemplo de outros recursos (os alunos escolherão um)
  static const String productsEndpoint = '/products';
  static const String usersEndpoint = '/users';
  static const String postsEndpoint = '/posts';
  static const String todosEndpoint = '/todos';
  static const String recipesEndpoint = '/recipes';

  /// Timeout padrão para requisições (em segundos)
  static const int requestTimeout = 10;

  /// Nome das chaves de armazenamento local
  static const String tokenKey = 'auth_token';

  /// Texto de erro padrão (para exibir na UI)
  static const String genericError = 'Algo deu errado. Tente novamente.';
}
