import 'package:lavanda/models/shipping_model.dart';

import 'billing_model.dart';

class UserModel {
  String token;
  String? id;
  String firstName;
  String lastName;
  String email;
  String username;
  String role;
  String avatarUrl;
  Billing billing;
  Shipping shipping;

  UserModel({
    required this.token,
    required this.email,
    required this.username,
    required this.role,
    required this.avatarUrl,
    required this.billing,
    required this.shipping,
    this.firstName = '',
    this.lastName = '',
    this.id,
  });

  factory UserModel.fromLoginJson(Map<String, dynamic> json) {
    return UserModel(
      token: json['token'] ?? '',
      email: json['user_email'] ?? '',
      username: json['user_nicename'] ?? '',
      role: 'customer',
      avatarUrl: '',
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      billing: Billing.empty(),
      shipping: Shipping.empty(),
    );
  }

  factory UserModel.fromCustomerJson(Map<String, dynamic> json, String token) {
    return UserModel(
      token: token,
      id: json['id']?.toString(),
      email: json['email'] ?? '',
      username: json['username'] ?? '',
      role: json['role'] ?? '',
      avatarUrl: json['avatar_url'] ?? '',
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      billing: Billing.fromJson(json['billing'] ?? {}),
      shipping: Shipping.fromJson(json['shipping'] ?? {}),
    );
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      token: json['token'] ?? '',
      id: json['id'],
      email: json['email'] ?? '',
      username: json['username'] ?? '',
      role: json['role'] ?? '',
      avatarUrl: json['avatarUrl'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      billing: Billing.fromJson(json['billing'] ?? {}),
      shipping: Shipping.fromJson(json['shipping'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'id': id,
      'email': email,
      'username': username,
      'role': role,
      'avatarUrl': avatarUrl,
      'billing': billing.toJson(),
      'shipping': shipping.toJson(),
      'firstName': firstName,
      'lastName': lastName,
    };
  }

  UserModel copyWith({
    String? firstName,
    String? lastName,
    String? email,
    Billing? billing,
    Shipping? shipping,
  }) {
    return UserModel(
      token: token,
      id: id,
      email: email ?? this.email,
      username: username,
      role: role,
      avatarUrl: avatarUrl,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      billing: billing ?? this.billing,
      shipping: shipping ?? this.shipping,
    );
  }
}
