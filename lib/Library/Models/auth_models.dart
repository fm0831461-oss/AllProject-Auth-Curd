class AuthModels {
  final String message;
  final bool status;

  AuthModels({required this.message, required this.status});
  factory AuthModels.fromJson(Map<String, dynamic> json) {
    return AuthModels(message: json["message"], status: json["statusCode"]);
  }
}
