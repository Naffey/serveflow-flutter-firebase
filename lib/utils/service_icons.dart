import 'package:flutter/material.dart';

class ServiceIconOption {
  final String key;
  final String label;
  final IconData icon;

  const ServiceIconOption({
    required this.key,
    required this.label,
    required this.icon,
  });
}

class ServiceIcons {
  static const List<ServiceIconOption> options = [
    ServiceIconOption(key: 'repair', label: 'Repair', icon: Icons.build_rounded),
    ServiceIconOption(key: 'cleaning', label: 'Cleaning', icon: Icons.cleaning_services_rounded),
    ServiceIconOption(key: 'electrical', label: 'Electrical', icon: Icons.electrical_services_rounded),
    ServiceIconOption(key: 'plumbing', label: 'Plumbing', icon: Icons.plumbing_rounded),
    ServiceIconOption(key: 'it_support', label: 'IT Support', icon: Icons.computer_rounded),
    ServiceIconOption(key: 'delivery', label: 'Delivery', icon: Icons.local_shipping_rounded),
    ServiceIconOption(key: 'design', label: 'Design', icon: Icons.palette_rounded),
    ServiceIconOption(key: 'consulting', label: 'Consulting', icon: Icons.support_agent_rounded),
  ];

  static IconData getIcon(String key) {
    return options
        .firstWhere(
          (item) => item.key == key,
          orElse: () => options.first,
        )
        .icon;
  }
}