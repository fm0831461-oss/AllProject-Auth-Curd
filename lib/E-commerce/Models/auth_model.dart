class AuthModel {
  final String message;
  final bool status;
  String? token;
  AuthModel({required this.message, required this.status, this.token});
  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      message: json["message"],
      status: json["status"],
      token: json["data"]?["token"] ?? "",
    );
  }
}
