import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/order_model.dart';

class ServiceCard extends StatelessWidget {
  final ServiceType service;
  final bool isSelected;
  final VoidCallback? onTap;

  const ServiceCard({
    super.key,
    required this.service,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withOpacity( 0.1)
              : AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.grey200,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.grey100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _getServiceIcon(),
                size: 28,
                color: isSelected ? AppColors.white : AppColors.grey600,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              _getServiceName(),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isSelected ? AppColors.primary : AppColors.grey700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _getServicePrice(),
              style: TextStyle(
                fontSize: 12,
                color: isSelected ? AppColors.primary : AppColors.grey500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getServiceIcon() {
    switch (service) {
      case ServiceType.carpetCleaning:
        return Icons.texture;
      case ServiceType.duvetCleaning:
        return Icons.bed;
      case ServiceType.dryCleaning:
        return Icons.dry_cleaning;
      case ServiceType.wetWash:
        return Icons.local_laundry_service;
      case ServiceType.ironingOnly:
        return Icons.iron;
      case ServiceType.whitening:
        return Icons.auto_awesome;
    }
  }

  String _getServiceName() {
    switch (service) {
      case ServiceType.carpetCleaning:
        return 'Carpet\nCleaning';
      case ServiceType.duvetCleaning:
        return 'Duvet\nCleaning';
      case ServiceType.dryCleaning:
        return 'Dry\nCleaning';
      case ServiceType.wetWash:
        return 'Wet\nWash';
      case ServiceType.ironingOnly:
        return 'Ironing\nOnly';
      case ServiceType.whitening:
        return 'Whitening';
    }
  }

  String _getServicePrice() {
    switch (service) {
      case ServiceType.carpetCleaning:
        return 'From KES 500';
      case ServiceType.duvetCleaning:
        return 'From KES 400';
      case ServiceType.dryCleaning:
        return 'From KES 300';
      case ServiceType.wetWash:
        return 'From KES 100';
      case ServiceType.ironingOnly:
        return 'From KES 50';
      case ServiceType.whitening:
        return 'From KES 200';
    }
  }
}
