import '../datasources/remote/api_client.dart';
import '../models/order_model.dart';
import '../../core/constants/api_endpoints.dart';

abstract class IOrderRepository {
  Future<List<Order>> getOrders();
  Future<Order> getOrderById(String orderId);
  Future<Order> createOrder(Map<String, dynamic> orderData);
  Future<Order> updateOrderStatus(String orderId, OrderStatus status);
  Future<void> cancelOrder(String orderId);
  Future<List<Order>> getOrdersByStatus(OrderStatus status);
}

class OrderRepository implements IOrderRepository {
  final ApiClient _apiClient;

  OrderRepository(this._apiClient);

  @override
  Future<List<Order>> getOrders() async {
    final response = await _apiClient.get(ApiEndpoints.orders);
    final data = response.data as List;
    return data
        .map((json) => Order.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<Order> getOrderById(String orderId) async {
    final response = await _apiClient.get('${ApiEndpoints.orders}/$orderId');
    return Order.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<Order> createOrder(Map<String, dynamic> orderData) async {
    final response = await _apiClient.post(
      ApiEndpoints.orders,
      data: orderData,
    );
    return Order.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<Order> updateOrderStatus(String orderId, OrderStatus status) async {
    final response = await _apiClient.patch(
      '${ApiEndpoints.orders}/$orderId/status',
      data: {'status': status.name},
    );
    return Order.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<void> cancelOrder(String orderId) async {
    await _apiClient.patch(
      '${ApiEndpoints.orders}/$orderId/status',
      data: {'status': OrderStatus.cancelled.name},
    );
  }

  @override
  Future<List<Order>> getOrdersByStatus(OrderStatus status) async {
    final response = await _apiClient.get(
      ApiEndpoints.orders,
      queryParameters: {'status': status.name},
    );
    final data = response.data as List;
    return data
        .map((json) => Order.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}

