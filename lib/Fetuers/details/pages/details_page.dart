import 'package:first_task/cubits/app/app_cubit.dart';
import 'package:first_task/core/helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppState>(
      builder: (context, state) {
        final goals = state.userWallets
            .where((wallet) => wallet.targetAmount > 0)
            .toList();
        final topWallet = state.userWallets.isEmpty
            ? null
            : (state.userWallets.toList()
                  ..sort((a, b) => b.balance.compareTo(a.balance)))
                .first;

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _AnalyticsCard(
                title: 'إجمالي البطاقات',
                value: formatMoney(state.totalCardsBalance)),
            const SizedBox(height: 12),
            _AnalyticsCard(
                title: 'عدد المحافظ',
                value: state.userWallets.length.toString()),
            const SizedBox(height: 12),
            _AnalyticsCard(
              title: 'أعلى محفظة',
              value: topWallet == null
                  ? '—'
                  : '${topWallet.name} • ${formatMoney(topWallet.balance)}',
            ),
            const SizedBox(height: 16),
            const Text('الأهداف',
                textAlign: TextAlign.right,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            if (goals.isEmpty)
              const _AnalyticsCard(
                  title: 'الأهداف', value: 'لا توجد محافظ هدف حالياً')
            else
              ...goals.map(
                (wallet) => Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xff262b45),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(wallet.name,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(value: wallet.progress / 100),
                      const SizedBox(height: 8),
                      Text(
                          '${wallet.progress.toStringAsFixed(1)}% • ${formatMoney(wallet.balance)} / ${formatMoney(wallet.targetAmount)}'),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _AnalyticsCard extends StatelessWidget {
  const _AnalyticsCard({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xff262b45),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(title, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 6),
          Text(value,
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
