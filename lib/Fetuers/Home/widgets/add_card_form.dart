import 'package:first_task/cubits/app/app_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddCardForm extends StatefulWidget {
  const AddCardForm({super.key});

  @override
  State<AddCardForm> createState() => _AddCardFormState();
}

class _AddCardFormState extends State<AddCardForm> {
  final _formKey = GlobalKey<FormState>();
  final _bankController = TextEditingController();
  final _numberController = TextEditingController();
  final _amountController = TextEditingController();

  final List<Color> _colors = const [
    Color(0xff3a86ff),
    Color(0xff8338ec),
    Color(0xff06d6a0),
    Color(0xffef476f),
  ];

  Color _selectedColor = const Color(0xff3a86ff);

  @override
  void dispose() {
    _bankController.dispose();
    _numberController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            const Text('إضافة بطاقة', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 16),
            _Field(controller: _bankController, label: 'اسم البنك'),
            const SizedBox(height: 12),
            _Field(controller: _numberController, label: 'رقم البطاقة'),
            const SizedBox(height: 12),
            _Field(
              controller: _amountController,
              label: 'الرصيد',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: _colors
                  .map(
                    (color) => GestureDetector(
                      onTap: () => setState(() => _selectedColor = color),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 6),
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _selectedColor == color
                                ? Colors.white
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () async {
                if (!_formKey.currentState!.validate()) return;
                await context.read<AppCubit>().addCard(
                      bank: _bankController.text.trim(),
                      cardNumber: _numberController.text.trim(),
                      amount:
                          double.tryParse(_amountController.text.trim()) ?? 0,
                      color: _selectedColor.value,
                    );
                if (context.mounted) Navigator.pop(context);
              },
              child: const Text('حفظ'),
            ),
            SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
          ],
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.controller,
    required this.label,
    this.keyboardType,
  });

  final TextEditingController controller;
  final String label;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: (value) =>
          (value == null || value.trim().isEmpty) ? 'هذا الحقل مطلوب' : null,
      textAlign: TextAlign.right,
      decoration: InputDecoration(labelText: label),
    );
  }
}
