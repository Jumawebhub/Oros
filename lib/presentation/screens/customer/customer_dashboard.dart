import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/order_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/order_provider.dart';
import '../../widgets/cards/dashboard_tile.dart';
import '../../widgets/cards/tracking_card.dart';
import '../../widgets/maps/simulated_live_map.dart';
import '../../../core/utils/helpers.dart';

class CustomerDashboard extends ConsumerWidget {
  const CustomerDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final demoOrders = ref.watch(demoOrdersProvider);
    
    // Find active order for tracking
    final activeOrder = demoOrders.where((o) => 
      o.status != OrderStatus.completed && 
      o.status != OrderStatus.cancelled &&
      o.status != OrderStatus.pending 
    ).firstOrNull;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome back,',
              style: TextStyle(color: AppColors.grey600, fontSize: 14),
            ),
            Text(
              user?.name ?? 'Customer',
              style: TextStyle(
                color: Theme.of(context).textTheme.titleLarge?.color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_outlined, color: Theme.of(context).appBarTheme.foregroundColor),
            onPressed: () {},
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: AppColors.primary,
              child: Text(
                user?.name.substring(0, 1).toUpperCase() ?? 'C',
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(orderProvider.notifier).loadOrders();
        },
        child: SingleChildScrollView( // Changed to scrollable to fit Map + Grid
          child: Column(
            children: [
              // Live Map Header
              SizedBox(
                height: 200,
                child: SimulatedLiveMap(isTracking: activeOrder != null),
              ),
              
              const SizedBox(height: 16),

              // Modules Grid
              GridView.count(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                shrinkWrap: true, // Important for nesting in scroll view
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 3, // Smaller tiles (3 per row)
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.3, // Compressed tiles (wider/shorter relative to before)
                children: [
                  DashboardTile(
                    title: 'New Order',
                    subtitle: 'Book',
                    icon: Icons.add_circle_outline,
                    color: AppColors.primary,
                    onTap: () => context.push('/new-order'),
                  ),
                  DashboardTile(
                    title: 'Track',
                    subtitle: activeOrder != null ? 'Active' : 'Empty',
                    icon: Icons.location_on_outlined,
                    color: Colors.orange,
                    onTap: () {
                       if (activeOrder != null) {
                        _showTrackingModal(context, activeOrder);
                      } else {
                        Helpers.showErrorSnackBar(context, 'No active order');
                      }
                    },
                  ),
                  DashboardTile(
                    title: 'History',
                    subtitle: 'Orders',
                    icon: Icons.history,
                    color: Colors.blue,
                    onTap: () => context.push('/orders'),
                  ),
                  DashboardTile(
                    title: 'Profile',
                    subtitle: 'Account',
                    icon: Icons.person_outline,
                    color: Colors.purple,
                    onTap: () => context.push('/profile'),
                  ),
                   DashboardTile(
                    title: 'Providers',
                    subtitle: 'Nearby',
                    icon: Icons.store_outlined,
                    color: Colors.teal,
                    onTap: () {
                       // Open Providers Modal
                   _showProvidersModal(context);
                },
              ),
              DashboardTile(
                title: 'Support',
                subtitle: 'Help',
                icon: Icons.headset_mic_outlined,
                color: Colors.pink,
                onTap: () => _showSupportDialog(context),
              ),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    ),
  ),
);
  }

  void _showTrackingModal(BuildContext context, dynamic order) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.6, // Reduced height
        decoration: const BoxDecoration(
          color: AppColors.grey100,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: 40, height: 4,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Expanded(child: TrackingCard(order: order)),
          ],
        ),
      ),
    );
  }
  
  void _showProvidersModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.6, // Reduced height
        decoration: const BoxDecoration(
          color: AppColors.grey100,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40, height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Text(
              'Providers Near You',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).textTheme.titleLarge?.color,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: 5, // Mock count
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardTheme.color,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          'https://images.unsplash.com/photo-1545173168-9f1947eebb8f?q=80&w=2671&auto=format&fit=crop',
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                          errorBuilder: (c, o, s) => Container(color: Colors.grey[300], width: 60, height: 60),
                        ),
                      ),
                      title: Text(
                        'Provider ${index + 1}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.star, size: 14, color: Colors.amber),
                              const SizedBox(width: 4),
                              Text('4.${8 - index} • ${(index + 1) * 0.5} km', style: const TextStyle(fontSize: 12)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          const Text('Wet Wash • Dry Clean', style: TextStyle(fontSize: 10, color: AppColors.grey500)),
                        ],
                      ),
                      trailing: TextButton(
                        onPressed: () {
                           context.pop(); // Close modal
                           context.push('/new-order'); // Go to order
                        },
                        child: const Text('Book'),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  void _showSupportDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Contact Support'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.phone, color: AppColors.primary),
              title: const Text('Call Us'),
              subtitle: const Text('+254 700 000 000'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.email, color: AppColors.primary),
              title: const Text('Email Us'),
              subtitle: const Text('support@oros.co.ke'),
              onTap: () {},
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
