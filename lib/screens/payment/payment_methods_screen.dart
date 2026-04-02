import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_shadows.dart';
import '../../core/routes/app_routes.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  int _savedCard = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.navyAppBar,
        foregroundColor: Colors.white,
        title: const Text('طرق الدفع'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_forward_ios_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Material(
          elevation: 8,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'المجموع',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.navy,
                      ),
                    ),
                    const Text(
                      '150.00 ر.س',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.navy,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                        context,
                        AppRoutes.orderSuccess,
                      );
                    },
                    child: const Text('ادفع الآن'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Align(
            alignment: Alignment.centerRight,
            child: Text(
              'البطاقات المحفوظة',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: AppColors.navy,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: AppShadows.cardSoft,
            ),
            child: Column(
              children: [
                _SavedRow(
                  selected: _savedCard == 0,
                  last4: '1234',
                  brand: _Brand.visa,
                  onTap: () => setState(() => _savedCard = 0),
                ),
                const Divider(height: 1),
                _SavedRow(
                  selected: _savedCard == 1,
                  last4: '5678',
                  brand: _Brand.mastercard,
                  onTap: () => setState(() => _savedCard = 1),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.add_circle_outline, color: AppColors.accentBlue),
                  title: const Text(
                    'إضافة بطاقة جديدة',
                    textAlign: TextAlign.right,
                    style: TextStyle(color: AppColors.accentBlue, fontWeight: FontWeight.w600),
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('ديمو: إضافة بطاقة')),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          const Align(
            alignment: Alignment.centerRight,
            child: Text(
              'الدفع السريع',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: AppColors.navy,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: AppShadows.cardSoft,
            ),
            child: Column(
              children: [
                ListTile(
                  title: const Text('Apple Pay', textAlign: TextAlign.right),
                  leading: Container(
                    width: 44,
                    height: 28,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      ' Pay',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                  onTap: () {},
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('STC Pay', textAlign: TextAlign.right),
                  leading: Container(
                    width: 44,
                    height: 28,
                    decoration: BoxDecoration(
                      color: const Color(0xFF5B2D8B),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      'STC',
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                  ),
                  onTap: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

enum _Brand { visa, mastercard }

class _SavedRow extends StatelessWidget {
  const _SavedRow({
    required this.selected,
    required this.last4,
    required this.brand,
    required this.onTap,
  });

  final bool selected;
  final String last4;
  final _Brand brand;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        child: Row(
          children: [
            if (selected)
              const Icon(Icons.check_circle, color: AppColors.success)
            else
              const SizedBox(width: 24),
            Expanded(
              child: Text(
                '**** $last4',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ),
            _BrandLogo(brand: brand),
          ],
        ),
      ),
    );
  }
}

class _BrandLogo extends StatelessWidget {
  const _BrandLogo({required this.brand});

  final _Brand brand;

  @override
  Widget build(BuildContext context) {
    if (brand == _Brand.visa) {
      return Container(
        width: 48,
        height: 32,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          gradient: const LinearGradient(
            colors: [Color(0xFF1A1F71), Color(0xFFF7B600)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        alignment: Alignment.center,
        child: const Text(
          'VISA',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      );
    }
    return Container(
      width: 48,
      height: 32,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        gradient: const LinearGradient(
          colors: [Color(0xFFEB001B), Color(0xFFF79E1B)],
        ),
      ),
      alignment: Alignment.center,
      child: const Text(
        'MC',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 11,
        ),
      ),
    );
  }
}
