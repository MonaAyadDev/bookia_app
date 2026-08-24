
class AuthParams {
  final String? name;
  final String? email;
  final String? password;
  final String? phone;
  final String? verifyCode; 
  final String? newPassword;
  final String? newPasswordConfirmation; //  "rePassword"

  AuthParams({
    this.name,
    this.email,
    this.password,
    this.phone,
    this.verifyCode,
    this.newPassword,
    this.newPasswordConfirmation,
  });

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      'name': name,
      'email': email,
      'password': password,
      'phone': phone,
      'resetCode': verifyCode,
      'newPassword': newPassword,
      'rePassword': newPasswordConfirmation,
    };
    map.removeWhere((key, value) => value == null);
    return map;
  }
}