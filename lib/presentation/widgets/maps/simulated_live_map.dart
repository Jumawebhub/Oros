import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class SimulatedLiveMap extends StatefulWidget {
  final bool isTracking;

  const SimulatedLiveMap({super.key, this.isTracking = false});

  @override
  State<SimulatedLiveMap> createState() => _SimulatedLiveMapState();
}

class _SimulatedLiveMapState extends State<SimulatedLiveMap> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Map Background
        Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            image: const DecorationImage(
              image: NetworkImage(
                  'https://images.unsplash.com/photo-1524661135-423995f22d0b?q=80&w=2674&auto=format&fit=crop'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        
        // Dark overlay for contrast
        Container(
          color: Colors.black.withOpacity(0.1),
        ),

        // Tracking / Loading Indicator
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: widget.isTracking 
                          ? AppColors.primary.withOpacity(0.3 * (1 - _controller.value))
                          : Colors.blue.withOpacity(0.3 * (1 - _controller.value)),
                      border: Border.all(
                        color: widget.isTracking ? AppColors.primary : Colors.blue,
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        widget.isTracking ? Icons.local_shipping : Icons.my_location,
                        color: widget.isTracking ? AppColors.primary : Colors.blue,
                        size: 30,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),
              if (widget.isTracking)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4),
                    ],
                  ),
                  child: const Text(
                    'Rider Nearby...',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppColors.grey900,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
