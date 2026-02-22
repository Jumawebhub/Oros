import 'package:equatable/equatable.dart';

enum ClaimType { lost, damaged }

enum ClaimStatus { pending, approved, rejected, compensated }

class Claim extends Equatable {
  final String id;
  final String orderId;
  final String customerId;
  final String? customerName;
  final ClaimType type;
  final String description;
  final List<String> evidence;
  final ClaimStatus status;
  final double? compensationAmount;
  final String? adminNotes;
  final DateTime createdAt;
  final DateTime? resolvedAt;

  const Claim({
    required this.id,
    required this.orderId,
    required this.customerId,
    this.customerName,
    required this.type,
    required this.description,
    required this.evidence,
    required this.status,
    this.compensationAmount,
    this.adminNotes,
    required this.createdAt,
    this.resolvedAt,
  });

  factory Claim.fromJson(Map<String, dynamic> json) {
    return Claim(
      id: json['id'] as String,
      orderId: json['orderId'] as String,
      customerId: json['customerId'] as String,
      customerName: json['customerName'] as String?,
      type: ClaimType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => ClaimType.damaged,
      ),
      description: json['description'] as String,
      evidence: List<String>.from(json['evidence'] as List),
      status: ClaimStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => ClaimStatus.pending,
      ),
      compensationAmount: (json['compensationAmount'] as num?)?.toDouble(),
      adminNotes: json['adminNotes'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      resolvedAt: json['resolvedAt'] != null
          ? DateTime.parse(json['resolvedAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'orderId': orderId,
      'customerId': customerId,
      'customerName': customerName,
      'type': type.name,
      'description': description,
      'evidence': evidence,
      'status': status.name,
      'compensationAmount': compensationAmount,
      'adminNotes': adminNotes,
      'createdAt': createdAt.toIso8601String(),
      'resolvedAt': resolvedAt?.toIso8601String(),
    };
  }

  Claim copyWith({
    String? id,
    String? orderId,
    String? customerId,
    String? customerName,
    ClaimType? type,
    String? description,
    List<String>? evidence,
    ClaimStatus? status,
    double? compensationAmount,
    String? adminNotes,
    DateTime? createdAt,
    DateTime? resolvedAt,
  }) {
    return Claim(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      customerId: customerId ?? this.customerId,
      customerName: customerName ?? this.customerName,
      type: type ?? this.type,
      description: description ?? this.description,
      evidence: evidence ?? this.evidence,
      status: status ?? this.status,
      compensationAmount: compensationAmount ?? this.compensationAmount,
      adminNotes: adminNotes ?? this.adminNotes,
      createdAt: createdAt ?? this.createdAt,
      resolvedAt: resolvedAt ?? this.resolvedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        orderId,
        customerId,
        customerName,
        type,
        description,
        evidence,
        status,
        compensationAmount,
        adminNotes,
        createdAt,
        resolvedAt,
      ];
}

