import 'package:equatable/equatable.dart';
import 'user_model.dart';
import 'latlng_model.dart';

class ServiceProvider extends Equatable {
  final String id;
  final String email;
  final String phone;
  final String name;
  final String businessName;
  final String? businessDescription;
  final int capacity;
  final List<String> services;
  final LatLng? location;
  final String address;
  final bool isAvailable;
  final double earnings;
  final double rating;
  final int completedOrders;
  final UserStatus status;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const ServiceProvider({
    required this.id,
    required this.email,
    required this.phone,
    required this.name,
    required this.businessName,
    this.businessDescription,
    required this.capacity,
    required this.services,
    this.location,
    required this.address,
    this.isAvailable = true,
    this.earnings = 0.0,
    this.rating = 0.0,
    this.completedOrders = 0,
    required this.status,
    required this.createdAt,
    this.updatedAt,
  });

  factory ServiceProvider.fromJson(Map<String, dynamic> json) {
    return ServiceProvider(
      id: json['id'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      name: json['name'] as String,
      businessName: json['businessName'] as String,
      businessDescription: json['businessDescription'] as String?,
      capacity: json['capacity'] as int,
      services: List<String>.from(json['services'] as List),
      location: json['location'] != null
          ? LatLng.fromJson(json['location'] as Map<String, dynamic>)
          : null,
      address: json['address'] as String,
      isAvailable: json['isAvailable'] as bool? ?? true,
      earnings: (json['earnings'] as num?)?.toDouble() ?? 0.0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      completedOrders: json['completedOrders'] as int? ?? 0,
      status: UserStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => UserStatus.pending,
      ),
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
      'businessName': businessName,
      'businessDescription': businessDescription,
      'capacity': capacity,
      'services': services,
      'location': location?.toJson(),
      'address': address,
      'isAvailable': isAvailable,
      'earnings': earnings,
      'rating': rating,
      'completedOrders': completedOrders,
      'status': status.name,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  ServiceProvider copyWith({
    String? id,
    String? email,
    String? phone,
    String? name,
    String? businessName,
    String? businessDescription,
    int? capacity,
    List<String>? services,
    LatLng? location,
    String? address,
    bool? isAvailable,
    double? earnings,
    double? rating,
    int? completedOrders,
    UserStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ServiceProvider(
      id: id ?? this.id,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      name: name ?? this.name,
      businessName: businessName ?? this.businessName,
      businessDescription: businessDescription ?? this.businessDescription,
      capacity: capacity ?? this.capacity,
      services: services ?? this.services,
      location: location ?? this.location,
      address: address ?? this.address,
      isAvailable: isAvailable ?? this.isAvailable,
      earnings: earnings ?? this.earnings,
      rating: rating ?? this.rating,
      completedOrders: completedOrders ?? this.completedOrders,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id, email, phone, name, businessName, businessDescription,
        capacity, services, location, address, isAvailable,
        earnings, rating, completedOrders, status, createdAt, updatedAt,
      ];
}

