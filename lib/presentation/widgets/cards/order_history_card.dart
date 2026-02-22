import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/order_model.dart';

class OrderHistoryCard extends StatelessWidget {
  final Order order;
  final VoidCallback onTap;

  const OrderHistoryCard({
    super.key,
    required this.order,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        border: Theme.of(context).cardTheme.shape is RoundedRectangleBorder
            ? Border.fromBorderSide((Theme.of(context).cardTheme.shape as RoundedRectangleBorder).side)
            : Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Row
                Row(
                  children: [
                    // Service Icon
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: _getServiceColor(order.service).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        _getServiceIcon(order.service),
                        color: _getServiceColor(order.service),
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Order Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _formatServiceType(order.service),
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).textTheme.titleMedium?.color,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Order #${order.id}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Theme.of(context).textTheme.bodySmall?.color,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Status Badge
                    _buildStatusBadge(order.status),
                  ],
                ),
                const SizedBox(height: 16),
                
                // Divider
                Divider(
                  height: 1,
                  color: Theme.of(context).dividerColor,
                ),
                const SizedBox(height: 12),
                
                // Items Summary
                Row(
                  children: [
                    Icon(
                      Icons.shopping_bag_outlined,
                      size: 16,
                      color: Theme.of(context).textTheme.bodySmall?.color,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        _getItemsSummary(order.items),
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.grey600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                
                // Date
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 16,
                      color: Theme.of(context).textTheme.bodySmall?.color,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      DateFormat('MMM dd, yyyy • hh:mm a').format(order.createdAt),
                      style: TextStyle(
                        fontSize: 13,
                        color: Theme.of(context).textTheme.bodyMedium?.color,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                
                // Address
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: Theme.of(context).textTheme.bodySmall?.color,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        order.pickupAddress,
                        style: TextStyle(
                          fontSize: 13,
                          color: Theme.of(context).textTheme.bodyMedium?.color,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                
                // Footer
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Price
                    Row(
                      children: [
                        Text(
                          'Total: ',
                          style: TextStyle(
                            fontSize: 14,
                            color: Theme.of(context).textTheme.bodySmall?.color,
                          ),
                        ),
                        Text(
                          'KES ${order.pricing.total.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    // Payment Status
                    _buildPaymentBadge(order.paymentStatus),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBadge(OrderStatus status) {
    Color color;
    String label;
    
    switch (status) {
      case OrderStatus.pending:
        color = Colors.orange;
        label = 'Pending';
        break;
      case OrderStatus.assigned:
        color = Colors.blue;
        label = 'Assigned';
        break;
      case OrderStatus.pickedUp:
        color = Colors.purple;
        label = 'Picked Up';
        break;
      case OrderStatus.inProgress:
        color = Colors.indigo;
        label = 'In Progress';
        break;
      case OrderStatus.ready:
        color = Colors.teal;
        label = 'Ready';
        break;
      case OrderStatus.delivered:
        color = Colors.green;
        label = 'Delivered';
        break;
      case OrderStatus.completed:
        color = Colors.green;
        label = 'Completed';
        break;
      case OrderStatus.cancelled:
        color = Colors.red;
        label = 'Cancelled';
        break;
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  Widget _buildPaymentBadge(PaymentStatus status) {
    Color color;
    IconData icon;
    
    switch (status) {
      case PaymentStatus.pending:
        color = Colors.orange;
        icon = Icons.schedule;
        break;
      case PaymentStatus.paid:
        color = Colors.green;
        icon = Icons.check_circle;
        break;
      case PaymentStatus.failed:
        color = Colors.red;
        icon = Icons.error;
        break;
      case PaymentStatus.refunded:
        color = Colors.blue;
        icon = Icons.refresh;
        break;
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            status.name.toUpperCase(),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Color _getServiceColor(ServiceType type) {
    switch (type) {
      case ServiceType.carpetCleaning:
        return Colors.brown;
      case ServiceType.duvetCleaning:
        return Colors.purple;
      case ServiceType.dryCleaning:
        return Colors.blue;
      case ServiceType.wetWash:
        return Colors.cyan;
      case ServiceType.ironingOnly:
        return Colors.orange;
      case ServiceType.whitening:
        return Colors.pink;
    }
  }

  IconData _getServiceIcon(ServiceType type) {
    switch (type) {
      case ServiceType.carpetCleaning:
        return Icons.cleaning_services;
      case ServiceType.duvetCleaning:
        return Icons.bed;
      case ServiceType.dryCleaning:
        return Icons.dry_cleaning;
      case ServiceType.wetWash:
        return Icons.water_drop;
      case ServiceType.ironingOnly:
        return Icons.iron;
      case ServiceType.whitening:
        return Icons.brightness_7;
    }
  }

  String _formatServiceType(ServiceType type) {
    switch (type) {
      case ServiceType.carpetCleaning:
        return 'Carpet Cleaning';
      case ServiceType.duvetCleaning:
        return 'Duvet Cleaning';
      case ServiceType.dryCleaning:
        return 'Dry Cleaning';
      case ServiceType.wetWash:
        return 'Wet Wash';
      case ServiceType.ironingOnly:
        return 'Ironing Only';
      case ServiceType.whitening:
        return 'Whitening';
    }
  }

  String _getItemsSummary(List<OrderItem> items) {
    if (items.isEmpty) return 'No items';
    if (items.length == 1) {
      return '${items[0].quantity}x ${items[0].type}';
    }
    final totalItems = items.fold<int>(0, (sum, item) => sum + item.quantity);
    return '$totalItems items (${items.length} types)';
  }
}
