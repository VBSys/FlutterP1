// lib/modules/auth/models/auth_models.dart

class LoginRequest {
  final String username;
  final String password;

  const LoginRequest({required this.username, required this.password});

  Map<String, dynamic> toJson() => {
    'username': username,
    'password': password,
    // 'expiresInMins': 60, // opcional no DummyJSON
  };
}

class AuthResponse {
  final String token;
  final int? id;
  final String? name;
  final String? email;

  const AuthResponse({required this.token, this.id, this.name, this.email});

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      token: json['token'] as String,
      id: json['id'] as int?,
      name: (json['firstName'] != null && json['lastName'] != null)
          ? '${json['firstName']} ${json['lastName']}'
          : null,
      email: json['email'] as String?,
    );
  }
}
