import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الدعم والمساعدة'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'كيف يمكننا مساعدتك؟',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.chat_bubble_outline, color: AppColors.navy),
            title: const Text('محادثة مباشرة'),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('ديمو: فتح المحادثة')),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.phone_outlined, color: AppColors.navy),
            title: const Text('اتصال'),
            subtitle: const Text('920000000'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.email_outlined, color: AppColors.navy),
            title: const Text('بريد إلكتروني'),
            subtitle: const Text('support@washdemo.app'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
