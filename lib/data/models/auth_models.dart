class AuthResponseModel {
  final String token;
  final String userId;
  final String email;

  AuthResponseModel({
    required this.token,
    required this.userId,
    required this.email,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      token: json['token'] as String,
      userId: json['userId'] as String? ?? '',
      email: json['email'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'userId': userId,
      'email': email,
    };
  }
}
