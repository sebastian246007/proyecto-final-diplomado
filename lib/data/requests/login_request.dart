class LoginRequest {
  final String email;
  final String contrasenha;

  LoginRequest({
    required this.email,
    required this.contrasenha,
  });

  Map<String, String> toFields() {
    return {
      "email": email,
      "contrasenha": contrasenha,
    };
  }
}
