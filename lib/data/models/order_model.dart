import 'package:equatable/equatable.dart';

enum ServiceType {
  carpetCleaning,
  duvetCleaning,
  dryCleaning,
  wetWash,
  ironingOnly,
  whitening,
}

enum OrderStatus {
  pending,
  assigned,
  pickedUp,
  inProgress,
  ready,
  delivered,
  completed,
  cancelled,
}

enum PaymentStatus { pending, paid, failed, refunded }

class Pricing extends Equatable {
  final double serviceAmount;
  final double transactionFee;
  final double total;

  const Pricing({
    required this.serviceAmount,
    required this.transactionFee,
    required this.total,
  });

  factory Pricing.fromJson(Map<String, dynamic> json) {
    return Pricing(
      serviceAmount: (json['serviceAmount'] as num).toDouble(),
      transactionFee: (json['transactionFee'] as num).toDouble(),
      total: (json['total'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'serviceAmount': serviceAmount,
      'transactionFee': transactionFee,
      'total': total,
    };
  }

  @override
  List<Object?> get props => [serviceAmount, transactionFee, total];
}

class OrderItem extends Equatable {
  final String id;
  final String type;
  final int quantity;
  final String description;
  final String? specialInstructions;
  final double price;
  final List<String> images;

  const OrderItem({
    required this.id,
    required this.type,
    required this.quantity,
    required this.description,
    this.specialInstructions,
    required this.price,
    this.images = const [],
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'] as String,
      type: json['type'] as String,
      quantity: json['quantity'] as int,
      description: json['description'] as String,
      specialInstructions: json['specialInstructions'] as String?,
      price: (json['price'] as num).toDouble(),
      images: (json['images'] as List?)?.map((e) => e as String).toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'quantity': quantity,
      'description': description,
      'specialInstructions': specialInstructions,
      'price': price,
      'images': images,
    };
  }

  @override
  List<Object?> get props => [id, type, quantity, description, specialInstructions, price, images];
}

class Order extends Equatable {
  final String id;
  final String customerId;
  final String? customerName;
  final String? providerId;
  final String? providerName;
  final String? riderId;
  final String? riderName;
  final String? riderPhone;
  final ServiceType service;
  final OrderStatus status;
  final List<OrderItem> items;
  final String pickupAddress;
  final String deliveryAddress;
  final DateTime scheduledPickup;
  final DateTime estimatedDelivery;
  final Pricing pricing;
  final PaymentStatus paymentStatus;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Order({
    required this.id,
    required this.customerId,
    this.customerName,
    this.providerId,
    this.providerName,
    this.riderId,
    this.riderName,
    this.riderPhone,
    required this.service,
    required this.status,
    required this.items,
    required this.pickupAddress,
    required this.deliveryAddress,
    required this.scheduledPickup,
    required this.estimatedDelivery,
    required this.pricing,
    required this.paymentStatus,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String,
      customerId: json['customerId'] as String,
      customerName: json['customerName'] as String?,
      providerId: json['providerId'] as String?,
      providerName: json['providerName'] as String?,
      riderId: json['riderId'] as String?,
      riderName: json['riderName'] as String?,
      riderPhone: json['riderPhone'] as String?,
      service: ServiceType.values.firstWhere(
        (e) => e.name == json['service'],
        orElse: () => ServiceType.wetWash,
      ),
      status: OrderStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => OrderStatus.pending,
      ),
      items: (json['items'] as List)
          .map((item) => OrderItem.fromJson(item as Map<String, dynamic>))
          .toList(),
      pickupAddress: json['pickupAddress'] as String,
      deliveryAddress: json['deliveryAddress'] as String,
      scheduledPickup: DateTime.parse(json['scheduledPickup'] as String),
      estimatedDelivery: DateTime.parse(json['estimatedDelivery'] as String),
      pricing: Pricing.fromJson(json['pricing'] as Map<String, dynamic>),
      paymentStatus: PaymentStatus.values.firstWhere(
        (e) => e.name == json['paymentStatus'],
        orElse: () => PaymentStatus.pending,
      ),
      notes: json['notes'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  @override
  List<Object?> get props => [
        id, customerId, customerName, providerId, providerName,
        riderId, riderName, riderPhone, service, status, items, pickupAddress,
        deliveryAddress, scheduledPickup, estimatedDelivery,
        pricing, paymentStatus, notes, createdAt, updatedAt,
      ];
}

