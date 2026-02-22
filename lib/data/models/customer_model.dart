import 'package:equatable/equatable.dart';
import 'user_model.dart';

class Customer extends Equatable {
  final String id;
  final String email;
  final String phone;
  final String name;
  final String address;
  final UserStatus status;
  final String? profileImage;
  final int loyaltyPoints;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const Customer({
    required this.id,
    required this.email,
    required this.phone,
    required this.name,
    required this.address,
    required this.status,
    this.profileImage,
    this.loyaltyPoints = 0,
    required this.createdAt,
    this.updatedAt,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json['id'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      name: json['name'] as String,
      address: json['address'] as String,
      status: UserStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => UserStatus.pending,
      ),
      profileImage: json['profileImage'] as String?,
      loyaltyPoints: json['loyaltyPoints'] as int? ?? 0,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'phone': phone,
      'name': name,
      'address': address,
      'status': status.name,
      'profileImage': profileImage,
      'loyaltyPoints': loyaltyPoints,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  Customer copyWith({
    String? id,
    String? email,
    String? phone,
    String? name,
    String? address,
    UserStatus? status,
    String? profileImage,
    int? loyaltyPoints,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Customer(
      id: id ?? this.id,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      name: name ?? this.name,
      address: address ?? this.address,
      status: status ?? this.status,
      profileImage: profileImage ?? this.profileImage,
      loyaltyPoints: loyaltyPoints ?? this.loyaltyPoints,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        email,
        phone,
        name,
        address,
        status,
        profileImage,
        loyaltyPoints,
        createdAt,
        updatedAt,
      ];
}

