import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../models/registered_car.dart';

class AddVehicleScreen extends StatefulWidget {
  const AddVehicleScreen({super.key});

  @override
  State<AddVehicleScreen> createState() => _AddVehicleScreenState();
}

class _AddVehicleScreenState extends State<AddVehicleScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _model = TextEditingController();
  final _plate = TextEditingController();
  bool _seeded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_seeded) return;
    final arg = ModalRoute.of(context)?.settings.arguments;
    if (arg is RegisteredCar) {
      _name.text = arg.nickname;
      _model.text = arg.modelLabel;
      _plate.text = arg.plate;
    }
    _seeded = true;
  }

  @override
  void dispose() {
    _name.dispose();
    _model.dispose();
    _plate.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final edit = ModalRoute.of(context)?.settings.arguments is RegisteredCar;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(edit ? 'تعديل المركبة' : 'إضافة مركبة'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _name,
                  textAlign: TextAlign.right,
                  decoration: const InputDecoration(labelText: 'اسم المركبة'),
                  validator: (v) =>
                      (v == null || v.isEmpty) ? 'مطلوب' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _model,
                  textAlign: TextAlign.right,
                  decoration: const InputDecoration(labelText: 'الموديل'),
                  validator: (v) =>
                      (v == null || v.isEmpty) ? 'مطلوب' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _plate,
                  textAlign: TextAlign.right,
                  decoration: const InputDecoration(labelText: 'لوحة الأرقام'),
                  validator: (v) =>
                      (v == null || v.isEmpty) ? 'مطلوب' : null,
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: () {
                    if (!_formKey.currentState!.validate()) return;
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(edit ? 'تم حفظ التعديل (ديمو)' : 'تمت الإضافة (ديمو)'),
                      ),
                    );
                  },
                  child: const Text('حفظ'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
