import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'screens/auth/forgot_password_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/signup_screen.dart';
import 'screens/booking/booking_details_screen.dart';
import 'screens/booking/order_success_screen.dart';
import 'screens/cars/add_vehicle_screen.dart';
import 'screens/cars/my_cars_screen.dart';
import 'screens/notifications/notifications_screen.dart';
import 'screens/orders/orders_screen.dart';
import 'screens/payment/payment_methods_screen.dart';
import 'screens/rating/service_rating_screen.dart';
import 'screens/services/service_selection_screen.dart';
import 'screens/settings/settings_screen.dart';
import 'screens/shell/main_shell.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/subscription/subscription_packages_screen.dart';
import 'screens/support/support_screen.dart';
import 'screens/tracking/order_tracking_screen.dart';
import 'screens/wallet/wallet_topup_screen.dart';

class WashApp extends StatelessWidget {
  const WashApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'washing app',
      theme: buildAppTheme(),
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (_) => const SplashScreen(),
        AppRoutes.login: (_) => const LoginScreen(),
        AppRoutes.signup: (_) => const SignupScreen(),
        AppRoutes.forgotPassword: (_) => const ForgotPasswordScreen(),
        AppRoutes.main: (_) => const MainShell(),
        AppRoutes.serviceSelection: (_) => const ServiceSelectionScreen(),
        AppRoutes.bookingDetails: (_) => const BookingDetailsScreen(),
        AppRoutes.payment: (_) => const PaymentMethodsScreen(),
        AppRoutes.orderTracking: (_) => const OrderTrackingScreen(),
        AppRoutes.serviceRating: (_) => const ServiceRatingScreen(),
        AppRoutes.subscriptionPackages: (_) =>
            const SubscriptionPackagesScreen(),
        AppRoutes.notifications: (_) => const NotificationsScreen(),
        AppRoutes.myCars: (_) => const MyCarsScreen(),
        AppRoutes.addVehicle: (_) => const AddVehicleScreen(),
        AppRoutes.orderHistory: (_) =>
            const OrdersScreen(title: 'سجل الطلبات'),
        AppRoutes.settings: (_) => const SettingsScreen(),
        AppRoutes.support: (_) => const SupportScreen(),
        AppRoutes.orderSuccess: (_) => const OrderSuccessScreen(),
        AppRoutes.walletTopUp: (_) => const WalletTopUpScreen(),
      },
    );
  }
}
