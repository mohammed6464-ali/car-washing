import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_shadows.dart';
import '../../data/mock/mock_data.dart';
import '../../models/notification_model.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  IconData _iconFor(NotificationModel n) {
    switch (n.iconType) {
      case 1:
        return Icons.local_offer_outlined;
      case 2:
        return Icons.notifications_active_outlined;
      default:
        return Icons.directions_car_filled_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final list = MockData.notifications;
    final group1 = list.take(3).toList();
    final group2 = list.skip(3).toList();

    return Scaffold(
      backgroundColor: AppColors.notificationsBg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'التنبيهات والاشعارات',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _CardGroup(
            children: group1
                .map(
                  (n) => _NotificationTile(
                    model: n,
                    icon: _iconFor(n),
                    showDivider: n != group1.last,
                  ),
                )
                .toList(),
          ),
          if (group2.isNotEmpty) ...[
            const SizedBox(height: 16),
            _CardGroup(
              children: group2
                  .map(
                    (n) => _NotificationTile(
                      model: n,
                      icon: _iconFor(n),
                      showDivider: false,
                    ),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}

class _CardGroup extends StatelessWidget {
  const _CardGroup({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppShadows.cardSoft,
      ),
      child: Column(children: children),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({
    required this.model,
    required this.icon,
    required this.showDivider,
  });

  final NotificationModel model;
  final IconData icon;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      model.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      model.body,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        height: 1.3,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        model.timeLabel,
                        style: const TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Icon(icon, color: AppColors.accentBlue, size: 28),
            ],
          ),
        ),
        if (showDivider) const Divider(height: 1),
      ],
    );
  }
}
