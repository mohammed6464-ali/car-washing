import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_shadows.dart';
import '../../core/routes/app_routes.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  double _balance = 240.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('المحفظة'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.navy, Color(0xFF1E3A7A)],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
              borderRadius: BorderRadius.circular(22),
              boxShadow: AppShadows.cardMedium,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text(
                  'الرصيد الحالي',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 8),
                Text(
                  '${_balance.toStringAsFixed(2)} ر.س',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white54),
                  ),
                  onPressed: () async {
                    final added = await Navigator.pushNamed<bool>(
                      context,
                      AppRoutes.walletTopUp,
                    );
                    if (added == true && mounted) {
                      setState(() => _balance += 100);
                    }
                  },
                  child: const Text('شحن الرصيد'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'آخر العمليات',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 12),
          ...List.generate(
            4,
            (i) => Card(
              child: ListTile(
                title: Text(i.isEven ? 'دفع خدمة غسيل' : 'شحن محفظة'),
                subtitle: Text('٢٥ أكتوبر ٢٠٢٥'),
                trailing: Text(
                  i.isEven ? '- 75 ر.س' : '+ 100 ر.س',
                  style: TextStyle(
                    color: i.isEven ? AppColors.redDot : AppColors.success,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
