import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/helpers.dart';
import '../../../data/models/order_model.dart';
import '../common/custom_button.dart';

class TrackingCard extends StatelessWidget {
  final Order order;

  const TrackingCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shadowColor: Colors.black.withOpacity( 0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Track Order #${order.id}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.grey900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Est. Delivery: ${Helpers.formatDateTime(order.estimatedDelivery)}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.grey600,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity( 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    order.status.name.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            
            // Timeline
            _buildTimeline(context),
            
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 16),
            
            // Rider Info
            if (order.riderId != null)
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.grey200,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.person, color: AppColors.grey600),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Your Rider',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.grey500,
                          ),
                        ),
                        Text(
                          order.riderName ?? 'Unknown',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => _callRider(order.riderPhone),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.phone),
                  ),
                ],
              )
            else
              const Center(
                child: Text(
                  'Assigning Rider...',
                  style: TextStyle(color: AppColors.grey500, fontStyle: FontStyle.italic),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeline(BuildContext context) {
    // Define steps
    final steps = [
      {'status': OrderStatus.pending, 'label': 'Placed'},
      {'status': OrderStatus.assigned, 'label': 'Assigned'},
      {'status': OrderStatus.pickedUp, 'label': 'Picked Up'},
      {'status': OrderStatus.inProgress, 'label': 'Processing'},
      {'status': OrderStatus.ready, 'label': 'Ready'},
      {'status': OrderStatus.delivered, 'label': 'Delivered'},
    ];

    // Find current index
    int currentIndex = -1;
    if (order.status == OrderStatus.completed) {
      currentIndex = steps.length;
    } else {
      currentIndex = steps.indexWhere((s) => s['status'] == order.status);
      if (currentIndex == -1) {
         // Handle special statuses like cancelled or map roughly
         currentIndex = 1; // Default fallback
      }
    }

    return Row(
      children: List.generate(steps.length, (index) {
        final step = steps[index];
        final isCompleted = index <= currentIndex;
        final isLast = index == steps.length - 1;

        return Expanded(
          child: Column(
            children: [
              Row(
                children: [
                   Expanded(
                     child: Container(
                       height: 2,
                       color: index == 0 ? Colors.transparent : (isCompleted ? AppColors.primary : AppColors.grey300),
                     ),
                   ),
                   Container(
                     width: 12, height: 12,
                     decoration: BoxDecoration(
                       shape: BoxShape.circle,
                       color: isCompleted ? AppColors.primary : AppColors.grey300,
                     ),
                   ),
                   Expanded(
                     child: Container(
                       height: 2,
                       color: isLast ? Colors.transparent : (index < currentIndex ? AppColors.primary : AppColors.grey300),
                     ),
                   ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                step['label'] as String,
                style: TextStyle(
                  fontSize: 10,
                  color: isCompleted ? AppColors.primary : AppColors.grey400,
                  fontWeight: isCompleted ? FontWeight.bold : FontWeight.normal,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      }),
    );
  }

  void _callRider(String? phone) async {
    if (phone == null) return;
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phone,
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }
}
