import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_shadows.dart';
import '../../core/routes/app_routes.dart';
import '../../data/mock/mock_data.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key, this.title = 'طلباتي'});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(title),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: MockData.pastOrders.length,
        itemBuilder: (context, i) {
          final o = MockData.pastOrders[i];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Material(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
              elevation: 0,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: AppShadows.cardSoft,
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  title: Text(
                    o.serviceName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text('${o.dateLabel} • ${o.totalLabel}'),
                  ),
                  trailing: Chip(
                    label: Text(o.statusLabel),
                    backgroundColor: AppColors.background,
                  ),
                  onTap: () {
                    showModalBottomSheet<void>(
                      context: context,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                      ),
                      builder: (ctx) => Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            ListTile(
                              title: const Text('تتبع الطلب'),
                              leading: const Icon(Icons.map_outlined),
                              onTap: () {
                                Navigator.pop(ctx);
                                Navigator.pushNamed(context, AppRoutes.orderTracking);
                              },
                            ),
                            ListTile(
                              title: const Text('تقييم الخدمة'),
                              leading: const Icon(Icons.star_outline),
                              onTap: () {
                                Navigator.pop(ctx);
                                Navigator.pushNamed(context, AppRoutes.serviceRating);
                              },
                            ),
                            ListTile(
                              title: const Text('إلغاء الطلب'),
                              leading: const Icon(Icons.cancel_outlined, color: AppColors.redDot),
                              onTap: () {
                                Navigator.pop(ctx);
                                showDialog<void>(
                                  context: context,
                                  builder: (dCtx) => AlertDialog(
                                    title: const Text('تأكيد الإلغاء'),
                                    content: const Text('هل تريد إلغاء هذا الطلب؟ (ديمو)'),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(dCtx),
                                        child: const Text('لا'),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(dCtx);
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            const SnackBar(content: Text('تم الإلغاء (ديمو)')),
                                          );
                                        },
                                        child: const Text('نعم'),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
