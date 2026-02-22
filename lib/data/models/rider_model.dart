import 'package:equatable/equatable.dart';
import 'user_model.dart';
import 'latlng_model.dart';

class MotorbikeDetails extends Equatable {
  final String plateNumber;
  final String model;
  final String year;

  const MotorbikeDetails({
    required this.plateNumber,
    required this.model,
    required this.year,
  });

  factory MotorbikeDetails.fromJson(Map<String, dynamic> json) {
    return MotorbikeDetails(
      plateNumber: json['plateNumber'] as String,
      model: json['model'] as String,
      year: json['year'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'plateNumber': plateNumber,
      'model': model,
      'year': year,
    };
  }

  @override
  List<Object?> get props => [plateNumber, model, year];
}

class Rider extends Equatable {
  final String id;
  final String email;
  final String phone;
  final String name;
  final MotorbikeDetails motorbikeDetails;
  final String licenseNumber;
  final String idNumber;
  final LatLng? location;
  final bool isAvailable;
  final double earnings;
  final double rating;
  final int completedTasks;
  final UserStatus status;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const Rider({
    required this.id,
    required this.email,
    required this.phone,
    required this.name,
    required this.motorbikeDetails,
    required this.licenseNumber,
    required this.idNumber,
    this.location,
    this.isAvailable = false,
    this.earnings = 0.0,
    this.rating = 0.0,
    this.completedTasks = 0,
    required this.status,
    required this.createdAt,
    this.updatedAt,
  });

  factory Rider.fromJson(Map<String, dynamic> json) {
    return Rider(
      id: json['id'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      name: json['name'] as String,
      motorbikeDetails: MotorbikeDetails.fromJson(
        json['motorbikeDetails'] as Map<String, dynamic>,
      ),
      licenseNumber: json['licenseNumber'] as String,
      idNumber: json['idNumber'] as String,
      location: json['location'] != null
          ? LatLng.fromJson(json['location'] as Map<String, dynamic>)
          : null,
      isAvailable: json['isAvailable'] as bool? ?? false,
      earnings: (json['earnings'] as num?)?.toDouble() ?? 0.0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      completedTasks: json['completedTasks'] as int? ?? 0,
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
      'motorbikeDetails': motorbikeDetails.toJson(),
      'licenseNumber': licenseNumber,
      'idNumber': idNumber,
      'location': location?.toJson(),
      'isAvailable': isAvailable,
      'earnings': earnings,
      'rating': rating,
      'completedTasks': completedTasks,
      'status': status.name,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  Rider copyWith({
    String? id,
    String? email,
    String? phone,
    String? name,
    MotorbikeDetails? motorbikeDetails,
    String? licenseNumber,
    String? idNumber,
    LatLng? location,
    bool? isAvailable,
    double? earnings,
    double? rating,
    int? completedTasks,
    UserStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Rider(
      id: id ?? this.id,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      name: name ?? this.name,
      motorbikeDetails: motorbikeDetails ?? this.motorbikeDetails,
      licenseNumber: licenseNumber ?? this.licenseNumber,
      idNumber: idNumber ?? this.idNumber,
      location: location ?? this.location,
      isAvailable: isAvailable ?? this.isAvailable,
      earnings: earnings ?? this.earnings,
      rating: rating ?? this.rating,
      completedTasks: completedTasks ?? this.completedTasks,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id, email, phone, name, motorbikeDetails, licenseNumber,
        idNumber, location, isAvailable, earnings, rating,
        completedTasks, status, createdAt, updatedAt,
      ];
}

