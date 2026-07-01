import 'user_model.dart';

class AuthResponseModel {
  final String token;
  final String? refreshToken;
  final UserModel? user;

  AuthResponseModel({
    required this.token,
    this.refreshToken,
    this.user,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    final token = json['token'] ??
        json['access_token'] ??
        json['accessToken'] ??
        json['jwt'] ??
        '';

    final refresh = json['refresh_token'] ?? json['refreshToken'];

    UserModel? user;
    if (json['user'] is Map<String, dynamic>) {
      user = UserModel.fromJson(json['user'] as Map<String, dynamic>);
    } else if (json['data'] is Map<String, dynamic>) {
      user = UserModel.fromJson(json['data'] as Map<String, dynamic>);
    }

    return AuthResponseModel(
      token: token.toString(),
      refreshToken: refresh?.toString(),
      user: user,
    );
  }
}
