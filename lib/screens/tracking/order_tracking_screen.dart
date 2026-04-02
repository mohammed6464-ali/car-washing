import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/image_urls.dart';
import '../../widgets/common/demo_network_image.dart';

class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: ColorFiltered(
              colorFilter: ColorFilter.mode(
                AppColors.navyDark.withValues(alpha: 0.75),
                BlendMode.srcATop,
              ),
              child: DemoNetworkImage(
                url: ImageUrls.mapPreview,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Column(
            children: [
              AppBar(
                backgroundColor: AppColors.navyDark,
                foregroundColor: Colors.white,
                elevation: 0,
                title: const Text('تتبع الطلب'),
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new_rounded),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: AppColors.mapOverlay,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Text(
                    'المهني في الطريق إليك: ٥ دقائق',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ),
              ),
              _TrackingSheet(),
            ],
          ),
          const Positioned(
            top: 120,
            left: 0,
            right: 0,
            child: Icon(
              Icons.directions_car_filled,
              color: Colors.white,
              size: 40,
            ),
          ),
        ],
      ),
    );
  }
}

class _TrackingSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.textMuted,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('ديمو: إجراء اتصال')),
                      );
                    },
                    icon: const Icon(Icons.phone_outlined, size: 18),
                    label: const Text('اتصال'),
                  ),
                  const Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        'أحمد الغسيل',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: AppColors.navyDark,
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star, color: AppColors.star, size: 18),
                          const SizedBox(width: 4),
                          Text(
                            '5.0',
                            style: TextStyle(
                              color: AppColors.navyDark.withValues(alpha: 0.8),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  ClipOval(
                    child: SizedBox(
                      width: 56,
                      height: 56,
                      child: DemoNetworkImage(
                        url: ImageUrls.washerAvatar,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _Timeline(),
            ],
          ),
        ),
      ),
    );
  }
}

class _Timeline extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _lineItem(
          done: true,
          title: 'تم استلام الطلب',
          active: false,
        ),
        const SizedBox(height: 8),
        _activeCard(),
        const SizedBox(height: 8),
        _lineItem(
          done: false,
          title: 'جاري الغسيل',
          active: false,
          pending: true,
        ),
      ],
    );
  }

  Widget _lineItem({
    required bool done,
    required String title,
    required bool active,
    bool pending = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: done ? AppColors.navy : AppColors.divider,
              ),
              child: done
                  ? const Icon(Icons.check, color: Colors.white, size: 16)
                  : pending
                      ? Icon(Icons.schedule, color: AppColors.textMuted, size: 16)
                      : null,
            ),
            Container(width: 2, height: 28, color: AppColors.divider),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: pending ? AppColors.textMuted : AppColors.navyDark,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _activeCard() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.navy,
              ),
            ),
            Container(width: 2, height: 40, color: AppColors.navy),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.navy,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const SizedBox(width: 8),
                Text(
                  '10:25 ص',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'في الطريق',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '10:25 ص',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.directions_car, color: Colors.white),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
