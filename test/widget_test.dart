import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:app_car_washing/app.dart';
import 'package:app_car_washing/providers/auth_demo_provider.dart';
import 'package:app_car_washing/providers/booking_flow_provider.dart';
import 'package:app_car_washing/providers/main_tab_provider.dart';

void main() {
  testWidgets('App loads splash', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthDemoProvider()),
          ChangeNotifierProvider(create: (_) => BookingFlowProvider()),
          ChangeNotifierProvider(create: (_) => MainTabProvider()),
        ],
        child: const WashApp(),
      ),
    );

    expect(find.textContaining('مغسلة'), findsWidgets);
    await tester.pump(const Duration(seconds: 3));
  });
}
