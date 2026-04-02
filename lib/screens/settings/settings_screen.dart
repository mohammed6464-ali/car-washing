import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;
  bool _sms = true;
  bool _email = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الإعدادات'),
      ),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('إشعارات التطبيق'),
            value: _notifications,
            activeColor: AppColors.navy,
            onChanged: (v) => setState(() => _notifications = v),
          ),
          SwitchListTile(
            title: const Text('رسائل نصية'),
            value: _sms,
            activeColor: AppColors.navy,
            onChanged: (v) => setState(() => _sms = v),
          ),
          SwitchListTile(
            title: const Text('بريد إلكتروني'),
            value: _email,
            activeColor: AppColors.navy,
            onChanged: (v) => setState(() => _email = v),
          ),
          const Divider(),
          ListTile(
            title: const Text('اللغة'),
            trailing: const Text('العربية'),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('ديمو: تغيير اللغة')),
              );
            },
          ),
          ListTile(
            title: const Text('سياسة الخصوصية'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
