import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/order_model.dart';
import '../../data/repositories/order_repository.dart';
import 'providers.dart';

// Order State
sealed class OrderState {
  const OrderState();
}

class OrderInitial extends OrderState {
  const OrderInitial();
}

class OrderLoading extends OrderState {
  const OrderLoading();
}

class OrderLoaded extends OrderState {
  final List<Order> orders;
  const OrderLoaded(this.orders);
}

class OrderSuccess extends OrderState {
  final Order order;
  final String message;
  const OrderSuccess(this.order, {this.message = 'Success'});
}

class OrderError extends OrderState {
  final String message;
  const OrderError(this.message);
}

// Order Notifier
class OrderNotifier extends StateNotifier<OrderState> {
  final IOrderRepository _orderRepository;

  OrderNotifier(this._orderRepository) : super(const OrderInitial());

  Future<void> loadOrders() async {
    state = const OrderLoading();
    try {
      final orders = await _orderRepository.getOrders();
      state = OrderLoaded(orders);
    } catch (e) {
      state = OrderError(e.toString());
    }
  }

  Future<void> createOrder(Map<String, dynamic> orderData) async {
    state = const OrderLoading();
    try {
      final order = await _orderRepository.createOrder(orderData);
      state = OrderSuccess(order, message: 'Order created successfully!');
    } catch (e) {
      state = OrderError(e.toString());
    }
  }

  Future<void> updateOrderStatus(String orderId, OrderStatus status) async {
    state = const OrderLoading();
    try {
      final order = await _orderRepository.updateOrderStatus(orderId, status);
      state = OrderSuccess(order, message: 'Order status updated!');
    } catch (e) {
      state = OrderError(e.toString());
    }
  }

  Future<void> cancelOrder(String orderId) async {
    state = const OrderLoading();
    try {
      await _orderRepository.cancelOrder(orderId);
      await loadOrders();
    } catch (e) {
      state = OrderError(e.toString());
    }
  }

  void clearState() {
    state = const OrderInitial();
  }
}

// Order Provider
final orderProvider = StateNotifierProvider<OrderNotifier, OrderState>((ref) {
  final orderRepository = ref.read(orderRepositoryProvider);
  return OrderNotifier(orderRepository);
});

// Fetch orders provider
final ordersProvider = FutureProvider<List<Order>>((ref) async {
  final orderRepository = ref.read(orderRepositoryProvider);
  return orderRepository.getOrders();
});

// Single order provider
final orderByIdProvider = FutureProvider.family<Order, String>((ref, orderId) async {
  final orderRepository = ref.read(orderRepositoryProvider);
  return orderRepository.getOrderById(orderId);
});

// Orders by status provider
final ordersByStatusProvider = FutureProvider.family<List<Order>, OrderStatus>((ref, status) async {
  final orderRepository = ref.read(orderRepositoryProvider);
  return orderRepository.getOrdersByStatus(status);
});

// Demo orders for testing
final demoOrdersProvider = Provider<List<Order>>((ref) {
  return [
    Order(
      id: 'ORD001',
      customerId: 'demo_customer_001',
      customerName: 'John Doe',
      service: ServiceType.wetWash,
      status: OrderStatus.pending,
      items: [
        const OrderItem(
          id: 'item1',
          type: 'Shirt',
          quantity: 5,
          description: 'Cotton shirts',
          price: 500,
        ),
      ],
      pickupAddress: '123 Kenyatta Avenue, Nairobi',
      deliveryAddress: '123 Kenyatta Avenue, Nairobi',
      scheduledPickup: DateTime.now().add(const Duration(hours: 2)),
      estimatedDelivery: DateTime.now().add(const Duration(days: 2)),
      pricing: const Pricing(serviceAmount: 500, transactionFee: 50, total: 550),
      paymentStatus: PaymentStatus.pending,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    Order(
      id: 'ORD002',
      customerId: 'demo_customer_001',
      customerName: 'John Doe',
      providerId: 'provider_001',
      providerName: 'CleanPro Services',
      service: ServiceType.dryCleaning,
      status: OrderStatus.inProgress,
      items: [
        const OrderItem(
          id: 'item2',
          type: 'Suit',
          quantity: 2,
          description: 'Business suits',
          price: 1500,
        ),
      ],
      pickupAddress: '456 Moi Avenue, Nairobi',
      deliveryAddress: '456 Moi Avenue, Nairobi',
      scheduledPickup: DateTime.now().subtract(const Duration(days: 1)),
      estimatedDelivery: DateTime.now().add(const Duration(days: 1)),
      pricing: const Pricing(serviceAmount: 1500, transactionFee: 150, total: 1650),
      paymentStatus: PaymentStatus.paid,
      riderId: 'rider_001',
      riderName: 'James Kamau',
      riderPhone: '+254712345678',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      updatedAt: DateTime.now(),
    ),
    Order(
      id: 'ORD003',
      customerId: 'demo_customer_001',
      customerName: 'John Doe',
      providerId: 'provider_002',
      providerName: 'SparkleClean Ltd',
      service: ServiceType.carpetCleaning,
      status: OrderStatus.completed,
      items: [
        const OrderItem(
          id: 'item3',
          type: 'Carpet',
          quantity: 1,
          description: 'Large living room carpet',
          price: 2000,
        ),
      ],
      pickupAddress: '789 Ngong Road, Nairobi',
      deliveryAddress: '789 Ngong Road, Nairobi',
      scheduledPickup: DateTime.now().subtract(const Duration(days: 5)),
      estimatedDelivery: DateTime.now().subtract(const Duration(days: 2)),
      pricing: const Pricing(serviceAmount: 2000, transactionFee: 200, total: 2200),
      paymentStatus: PaymentStatus.paid,
      riderId: 'rider_002',
      riderName: 'Mary Wanjiku',
      riderPhone: '+254723456789',
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      updatedAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Order(
      id: 'ORD004',
      customerId: 'demo_customer_001',
      customerName: 'John Doe',
      service: ServiceType.duvetCleaning,
      status: OrderStatus.cancelled,
      items: [
        const OrderItem(
          id: 'item4',
          type: 'Duvet',
          quantity: 2,
          description: 'Queen size duvets',
          price: 800,
        ),
      ],
      pickupAddress: '321 Kilimani Road, Nairobi',
      deliveryAddress: '321 Kilimani Road, Nairobi',
      scheduledPickup: DateTime.now().subtract(const Duration(days: 7)),
      estimatedDelivery: DateTime.now().subtract(const Duration(days: 4)),
      pricing: const Pricing(serviceAmount: 800, transactionFee: 80, total: 880),
      paymentStatus: PaymentStatus.refunded,
      notes: 'Cancelled by customer - schedule conflict',
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
      updatedAt: DateTime.now().subtract(const Duration(days: 6)),
    ),
    Order(
      id: 'ORD005',
      customerId: 'demo_customer_001',
      customerName: 'John Doe',
      providerId: 'provider_003',
      providerName: 'FreshPress Laundry',
      service: ServiceType.ironingOnly,
      status: OrderStatus.ready,
      items: [
        const OrderItem(
          id: 'item5',
          type: 'Mixed Clothes',
          quantity: 15,
          description: 'Shirts, trousers, and dresses',
          price: 750,
          specialInstructions: 'Please use light starch',
        ),
      ],
      pickupAddress: '555 Westlands Avenue, Nairobi',
      deliveryAddress: '555 Westlands Avenue, Nairobi',
      scheduledPickup: DateTime.now().subtract(const Duration(hours: 12)),
      estimatedDelivery: DateTime.now().add(const Duration(hours: 6)),
      pricing: const Pricing(serviceAmount: 750, transactionFee: 75, total: 825),
      paymentStatus: PaymentStatus.paid,
      riderId: 'rider_003',
      riderName: 'Peter Omondi',
      riderPhone: '+254734567890',
      createdAt: DateTime.now().subtract(const Duration(hours: 12)),
      updatedAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    Order(
      id: 'ORD006',
      customerId: 'demo_customer_001',
      customerName: 'John Doe',
      providerId: 'provider_001',
      providerName: 'CleanPro Services',
      service: ServiceType.whitening,
      status: OrderStatus.pickedUp,
      items: [
        const OrderItem(
          id: 'item6',
          type: 'White Shirts',
          quantity: 8,
          description: 'White cotton shirts',
          price: 1200,
        ),
      ],
      pickupAddress: '888 Karen Road, Nairobi',
      deliveryAddress: '888 Karen Road, Nairobi',
      scheduledPickup: DateTime.now().subtract(const Duration(hours: 3)),
      estimatedDelivery: DateTime.now().add(const Duration(days: 1, hours: 12)),
      pricing: const Pricing(serviceAmount: 1200, transactionFee: 120, total: 1320),
      paymentStatus: PaymentStatus.paid,
      riderId: 'rider_001',
      riderName: 'James Kamau',
      riderPhone: '+254712345678',
      createdAt: DateTime.now().subtract(const Duration(hours: 4)),
      updatedAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    Order(
      id: 'ORD007',
      customerId: 'demo_customer_001',
      customerName: 'John Doe',
      providerId: 'provider_002',
      providerName: 'SparkleClean Ltd',
      service: ServiceType.wetWash,
      status: OrderStatus.completed,
      items: [
        const OrderItem(
          id: 'item7',
          type: 'Bedsheets',
          quantity: 4,
          description: 'King size bedsheets',
          price: 600,
        ),
        const OrderItem(
          id: 'item8',
          type: 'Towels',
          quantity: 6,
          description: 'Bath towels',
          price: 300,
        ),
      ],
      pickupAddress: '999 Lavington Drive, Nairobi',
      deliveryAddress: '999 Lavington Drive, Nairobi',
      scheduledPickup: DateTime.now().subtract(const Duration(days: 10)),
      estimatedDelivery: DateTime.now().subtract(const Duration(days: 7)),
      pricing: const Pricing(serviceAmount: 900, transactionFee: 90, total: 990),
      paymentStatus: PaymentStatus.paid,
      riderId: 'rider_002',
      riderName: 'Mary Wanjiku',
      riderPhone: '+254723456789',
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
      updatedAt: DateTime.now().subtract(const Duration(days: 7)),
    ),
  ];
});

