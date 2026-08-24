class User {
  final String? name;
  final String? email;
  final String? role;
 
  User({this.name, this.email, this.role});
 
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'],
      email: json['email'],
      role: json['role'],
    );
  }
 
  Map<String, dynamic> toJson() {
    return {'name': name, 'email': email, 'role': role};
  }
}
 