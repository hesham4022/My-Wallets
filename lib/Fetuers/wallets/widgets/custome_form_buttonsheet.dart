import 'package:first_task/cubits/app/app_cubit.dart';
import 'package:first_task/models/wallet_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WalletFormBottomSheet extends StatefulWidget {
  final WalletModel? model;
  final void Function(WalletModel updatedModel)? onSubmit;

  const WalletFormBottomSheet({super.key, this.model, this.onSubmit});

  @override
  State<WalletFormBottomSheet> createState() => _WalletFormBottomSheetState();
}

class _WalletFormBottomSheetState extends State<WalletFormBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _targetController = TextEditingController();
  String _walletType = WalletTypes.spending;
  Color _color = const Color(0xff4f80ff);

  final _colors = const [
    Color(0xff4f80ff),
    Color(0xff06d6a0),
    Color(0xffef476f),
    Color(0xfff4a261),
  ];

  @override
  void initState() {
    super.initState();
    final wallet = widget.model;
    if (wallet != null) {
      _nameController.text = wallet.name;
      _targetController.text = wallet.targetAmount.toString();
      _walletType = wallet.walletType;
      _color = Color(wallet.colorValue);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _targetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        16,
        16,
        MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('إضافة محفظة', style: TextStyle(fontSize: 20)),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                textAlign: TextAlign.right,
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? 'اسم المحفظة مطلوب'
                    : null,
                decoration: const InputDecoration(labelText: 'اسم المحفظة'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _walletType,
                decoration: const InputDecoration(labelText: 'نوع المحفظة'),
                items: const [
                  DropdownMenuItem(
                      value: WalletTypes.spending, child: Text('مصروفات')),
                  DropdownMenuItem(
                      value: WalletTypes.savings, child: Text('ادخار')),
                  DropdownMenuItem(value: WalletTypes.goal, child: Text('هدف')),
                ],
                onChanged: (value) => setState(() => _walletType = value!),
              ),
              const SizedBox(height: 12),
              if (_walletType == WalletTypes.goal)
                TextFormField(
                  controller: _targetController,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.right,
                  validator: (value) {
                    if (_walletType != WalletTypes.goal) return null;
                    final parsed = double.tryParse(value ?? '');
                    if (parsed == null || parsed <= 0) {
                      return 'حدد هدفاً صحيحاً';
                    }
                    return null;
                  },
                  decoration: const InputDecoration(labelText: 'الهدف المالي'),
                ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: _colors
                    .map(
                      (item) => GestureDetector(
                        onTap: () => setState(() => _color = item),
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: item,
                            border: Border.all(
                              color: _color == item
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
                  await context.read<AppCubit>().addWallet(
                        name: _nameController.text.trim(),
                        walletType: _walletType,
                        colorValue: _color.value,
                        targetAmount: _walletType == WalletTypes.goal
                            ? double.parse(_targetController.text.trim())
                            : 0,
                      );
                  if (mounted) Navigator.pop(context);
                },
                child: const Text('حفظ'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
