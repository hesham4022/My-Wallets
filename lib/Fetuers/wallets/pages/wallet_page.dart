import 'package:first_task/cubits/app/app_cubit.dart';
import 'package:first_task/Fetuers/wallets/widgets/custome_form_buttonsheet.dart';
import 'package:first_task/core/helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WalletPage extends StatelessWidget {
  const WalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppState>(
      builder: (context, state) {
        final wallets = state.wallets;
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
            children: [
              _WalletActionPanel(state: state),
              const SizedBox(height: 16),
              ...wallets.map(
                (wallet) => Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xff262b45),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: Color(wallet.colorValue),
                        child: Icon(
                          wallet.isSystem ? Icons.inventory_2 : Icons.wallet,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(wallet.name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 18)),
                            const SizedBox(height: 4),
                            Text(formatMoney(wallet.balance)),
                            const SizedBox(height: 4),
                            Text(
                              wallet.walletType,
                              style: const TextStyle(color: Colors.white70),
                            ),
                            if (wallet.targetAmount > 0)
                              Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: LinearProgressIndicator(
                                  value: wallet.progress / 100,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                          ],
                        ),
                      ),
                      if (!wallet.isSystem)
                        IconButton(
                          onPressed: () async {
                            final key = wallet.key;
                            if (key is int) {
                              await context.read<AppCubit>().deleteWallet(key);
                            }
                          },
                          icon: const Icon(Icons.delete_outline),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (_) => const WalletFormBottomSheet(),
              );
            },
            icon: const Icon(Icons.add),
            label: const Text('إضافة محفظة'),
          ),
        );
      },
    );
  }
}

class _WalletActionPanel extends StatefulWidget {
  const _WalletActionPanel({required this.state});

  final AppState state;

  @override
  State<_WalletActionPanel> createState() => _WalletActionPanelState();
}

class _WalletActionPanelState extends State<_WalletActionPanel> {
  String _mode = 'income';
  int? _cardKey;
  int? _targetWalletKey;
  int? _fromWalletKey;
  int? _toWalletKey;
  final _amountController = TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cards = widget.state.cards;
    final userWallets = widget.state.userWallets;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xff262b45),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const Text('تنفيذ عملية',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          OperationTabs(
            selected: _mode,
            onChanged: (value) => setState(() => _mode = value),
          ),
          const SizedBox(height: 12),
          if (_mode == 'income') ...[
            DropdownButtonFormField<int>(
              value: _cardKey,
              items: cards
                  .where((card) => card.key is int)
                  .map((card) => DropdownMenuItem<int>(
                        value: card.key as int,
                        child: Text(card.bank),
                      ))
                  .toList(),
              onChanged: (value) => setState(() => _cardKey = value),
              decoration: const InputDecoration(labelText: 'اختر البطاقة'),
            ),
          ],
          if (_mode == 'distribute') ...[
            DropdownButtonFormField<int>(
              value: _targetWalletKey,
              items: userWallets
                  .where((wallet) => wallet.key is int)
                  .map((wallet) => DropdownMenuItem<int>(
                        value: wallet.key as int,
                        child: Text(wallet.name),
                      ))
                  .toList(),
              onChanged: (value) => setState(() => _targetWalletKey = value),
              decoration: const InputDecoration(labelText: 'إلى محفظة'),
            ),
          ],
          if (_mode == 'transfer') ...[
            DropdownButtonFormField<int>(
              value: _fromWalletKey,
              items: userWallets
                  .where((wallet) => wallet.key is int)
                  .map((wallet) => DropdownMenuItem<int>(
                        value: wallet.key as int,
                        child: Text('من: ${wallet.name}'),
                      ))
                  .toList(),
              onChanged: (value) => setState(() => _fromWalletKey = value),
              decoration: const InputDecoration(labelText: 'من محفظة'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<int>(
              value: _toWalletKey,
              items: userWallets
                  .where((wallet) => wallet.key is int)
                  .map((wallet) => DropdownMenuItem<int>(
                        value: wallet.key as int,
                        child: Text('إلى: ${wallet.name}'),
                      ))
                  .toList(),
              onChanged: (value) => setState(() => _toWalletKey = value),
              decoration: const InputDecoration(labelText: 'إلى محفظة'),
            ),
          ],
          if (_mode == 'withdraw') ...[
            DropdownButtonFormField<int>(
              value: _fromWalletKey,
              items: userWallets
                  .where((wallet) => wallet.key is int)
                  .map((wallet) => DropdownMenuItem<int>(
                        value: wallet.key as int,
                        child: Text(wallet.name),
                      ))
                  .toList(),
              onChanged: (value) => setState(() => _fromWalletKey = value),
              decoration: const InputDecoration(labelText: 'من محفظة'),
            ),
          ],
          const SizedBox(height: 12),
          TextField(
            controller: _amountController,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.right,
            decoration: const InputDecoration(labelText: 'المبلغ'),
          ),
          const SizedBox(height: 14),
          Align(
            alignment: Alignment.centerLeft,
            child: FilledButton(
              onPressed: () async {
                final amount =
                    double.tryParse(_amountController.text.trim()) ?? 0;
                final cubit = context.read<AppCubit>();
                switch (_mode) {
                  case 'income':
                    if (_cardKey != null) {
                      await cubit.transferFromCardToRemaining(
                        cardKey: _cardKey!,
                        amount: amount,
                      );
                    }
                    break;
                  case 'distribute':
                    if (_targetWalletKey != null) {
                      await cubit.distributeFromRemaining(
                        walletKey: _targetWalletKey!,
                        amount: amount,
                      );
                    }
                    break;
                  case 'transfer':
                    if (_fromWalletKey != null && _toWalletKey != null) {
                      await cubit.transferBetweenWallets(
                        fromWalletKey: _fromWalletKey!,
                        toWalletKey: _toWalletKey!,
                        amount: amount,
                      );
                    }
                    break;
                  case 'withdraw':
                    if (_fromWalletKey != null) {
                      await cubit.withdrawFromWallet(
                        walletKey: _fromWalletKey!,
                        amount: amount,
                      );
                    }
                    break;
                }
                _amountController.clear();
              },
              child: const Text('تنفيذ'),
            ),
          ),
        ],
      ),
    );
  }
}

class OperationTabs extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onChanged;

  const OperationTabs({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  static const _items = [
    ('income', 'إضافة من بطاقة'),
    ('distribute', 'توزيع'),
    ('transfer', 'نقل'),
    ('withdraw', 'سحب'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFF232B52),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: Colors.white.withOpacity(0.35),
          width: 1,
        ),
      ),
      child: Row(
        children: _items.map((item) {
          final isSelected = selected == item.$1;

          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(item.$1),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeInOut,
                decoration: BoxDecoration(
                  color:
                      isSelected ? const Color(0xFF5B84FF) : Colors.transparent,
                  borderRadius: BorderRadius.circular(26),
                ),
                alignment: Alignment.center,
                child: Text(
                  item.$2,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
