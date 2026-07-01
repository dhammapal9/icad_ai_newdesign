import 'dart:convert';

class UserModel {
  final String id;
  final String username;
  final String? email;
  final String? fullName;
  final String? avatarUrl;
  final String? role;

  UserModel({
    required this.id,
    required this.username,
    this.email,
    this.fullName,
    this.avatarUrl,
    this.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: (json['id'] ?? json['_id'] ?? '').toString(),
      username: json['username'] ?? json['user_name'] ?? '',
      email: json['email'],
      fullName: json['full_name'] ?? json['fullName'] ?? json['name'],
      avatarUrl: json['avatar_url'] ?? json['avatar'],
      role: json['role'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'username': username,
        'email': email,
        'full_name': fullName,
        'avatar_url': avatarUrl,
        'role': role,
      };

  String toJsonString() => jsonEncode(toJson());

  factory UserModel.fromJsonString(String source) =>
      UserModel.fromJson(jsonDecode(source) as Map<String, dynamic>);
}
