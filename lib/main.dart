import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'providers/auth_demo_provider.dart';
import 'providers/booking_flow_provider.dart';
import 'providers/main_tab_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthDemoProvider()),
        ChangeNotifierProvider(create: (_) => BookingFlowProvider()),
        ChangeNotifierProvider(create: (_) => MainTabProvider()),
      ],
      child: const WashApp(),
    ),
  );
}
