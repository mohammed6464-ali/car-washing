import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../providers/main_tab_provider.dart';
import '../../widgets/common/navy_bottom_nav.dart';
import '../home/home_screen.dart';
import '../orders/orders_screen.dart';
import '../profile/profile_screen.dart';
import '../wallet/wallet_screen.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context) {
    final tab = context.watch<MainTabProvider>().index;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        child: <Widget>[
          const HomeScreen(key: ValueKey('home')),
          const OrdersScreen(key: ValueKey('orders')),
          const WalletScreen(key: ValueKey('wallet')),
          const ProfileScreen(key: ValueKey('profile')),
        ][tab],
      ),
      bottomNavigationBar: NavyBottomNav(
        currentIndex: tab,
        onTap: (i) => context.read<MainTabProvider>().setTab(i),
      ),
    );
  }
}
