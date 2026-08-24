import 'package:bookia_app/features/auth/data/models/auth_respons/user.dart';


class AuthRespons {
  final String? message;
  final String? status;
  final String? statusMsg;
  final User? user;
  final String? token;

  AuthRespons({
    this.message,
    this.status,
    this.statusMsg,
    this.user,
    this.token,
  });

  factory AuthRespons.fromJson(Map<String, dynamic> json) {
    return AuthRespons(
      message: json['message'],
      status: json['status'],
      statusMsg: json['statusMsg'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      token: json['token'],
    );
  }
}