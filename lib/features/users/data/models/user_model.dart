import 'package:riverpod_mvvm/features/users/domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.name,
    required super.email,
    required super.username,
    required super.phone,
    required super.website,
    required super.companyName,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      username: json['username'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      website: json['website'] as String? ?? '',
      companyName: json['company'] != null && json['company']['name'] != null
          ? json['company']['name'] as String
          : '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'username': username,
      'phone': phone,
      'website': website,
      'company': {'name': companyName},
    };
  }

  User toEntity() {
    return User(
      id: id,
      name: name,
      email: email,
      username: username,
      phone: phone,
      website: website,
      companyName: companyName,
    );
  }
}
