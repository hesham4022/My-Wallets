import 'package:first_task/cubits/app/app_cubit.dart';
import 'package:first_task/core/helper.dart';
import 'package:first_task/models/transaction_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyWalletsInhomepage extends StatelessWidget {
  const MyWalletsInhomepage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppState>(
      builder: (context, state) {
        final wallets = state.userWallets;
        final transactions = state.transactions.take(5).toList();

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          children: [
            if (wallets.isNotEmpty)
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: wallets
                    .map(
                      (wallet) => Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: Color(wallet.colorValue).withOpacity(.18),
                          borderRadius: BorderRadius.circular(99),
                          border: Border.all(color: Color(wallet.colorValue)),
                        ),
                        child: Text(
                          wallet.targetAmount > 0
                              ? '${wallet.name} ${wallet.progress.toStringAsFixed(1)}%'
                              : wallet.name,
                        ),
                      ),
                    )
                    .toList(),
              ),
            const SizedBox(height: 16),
            const Text('آخر المعاملات',
                textAlign: TextAlign.right,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            if (transactions.isEmpty)
              const _EmptyState(
                  text: 'لسه مفيش معاملات. ابدأ بإضافة بطاقة أو محفظة.')
            else
              ...transactions.map((tx) => _TransactionCard(transaction: tx)),
          ],
        );
      },
    );
  }
}

class _TransactionCard extends StatelessWidget {
  const _TransactionCard({required this.transaction});

  final TransactionModel transaction;

  @override
  Widget build(BuildContext context) {
    final isNegative = transaction.type == TransactionTypes.withdraw ||
        transaction.type == TransactionTypes.transfer;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xff262b45),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor:
                (isNegative ? Colors.redAccent : Colors.green).withOpacity(.16),
            child: Icon(
              isNegative ? Icons.north_east : Icons.south_west,
              color: isNegative ? Colors.redAccent : Colors.green,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(transaction.title,
                    textAlign: TextAlign.right,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(
                  transaction.toWalletName ?? transaction.fromWalletName ?? '',
                  textAlign: TextAlign.right,
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 4),
                Text(formatTransactionDate(transaction.createdAt),
                    textAlign: TextAlign.right,
                    style:
                        const TextStyle(color: Colors.white54, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '${isNegative ? '-' : '+'} ${formatMoney(transaction.amount)}',
            style: TextStyle(
              color: isNegative ? Colors.redAccent : Colors.green,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xff262b45),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(text, textAlign: TextAlign.center),
    );
  }
}

// import 'package:first_task/Fetuers/Home/widgets/custom_card.dart';
// import 'package:first_task/Fetuers/Home/widgets/custome_shape.dart';
// import 'package:first_task/cubits/app/app_cubit.dart';
// import 'package:first_task/core/helper.dart';
// import 'package:first_task/custom_widget/custom_widget_of_homePage/precentage_shape.dart';
// import 'package:first_task/models/transaction_model.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class MyWalletsInhomepage extends StatelessWidget {
//   const MyWalletsInhomepage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<AppCubit, AppState>(
//       builder: (context, state) {
//         final wallets = state.userWallets;
//         final remaining = state.remainingWallet;
//         final transactions = state.transactions.take(1).toList();

//         final topWallets = wallets.take(4).toList();

//         return SingleChildScrollView(
//           child: Column(
//             children: [
//               const SizedBox(height: 10),
//               SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: Row(
//                   children: [
//                     if (remaining != null)
//                       Padding(
//                         padding: const EdgeInsets.only(right: 6),
//                         child: CustomShape(
//                           color: const Color(0xff757575),
//                           text: "Remaining ${formatMoney(remaining.balance)}",
//                         ),
//                       ),
//                     ...topWallets
//                         .map(
//                           (wallet) => Padding(
//                             padding: const EdgeInsets.only(right: 6),
//                             child: CustomShape(
//                               color: Color(wallet.colorValue),
//                               text: wallet.targetAmount > 0
//                                   ? "${wallet.progress.toStringAsFixed(1)}% ${wallet.name}"
//                                   : wallet.name,
//                             ),
//                           ),
//                         )
//                         .toList(),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 20),
//               BalanceIndicator(
//                 current: state.totalWalletBalance,
//                 total: state.totalTargetAmount,
//                 radius: 110,
//                 desText: 'الرصيد الإجمالي',
//                 available: "",
//               ),
//               const SizedBox(height: 15),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   Custom_Card(
//                     iconcard: Icon(Icons.call_split, color: Colors.white),
//                     textcard: "توزيع",
//                   ),
//                   Custom_Card(
//                     iconcard: Icon(Icons.swap_horiz, color: Colors.white),
//                     textcard: "نقل",
//                   ),
//                   Custom_Card(
//                     iconcard:
//                         Icon(Icons.remove_circle_rounded, color: Colors.white),
//                     textcard: "سحب",
//                   ),
//                   Custom_Card(
//                     iconcard:
//                         Icon(Icons.add_circle_rounded, color: Colors.white),
//                     textcard: "إضافة",
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 10),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 20),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(
//                       children: [
//                         const Text("تراجع",
//                             style: TextStyle(color: Colors.white)),
//                         const SizedBox(width: 7),
//                         Transform(
//                           alignment: Alignment.center,
//                           transform: Matrix4.rotationY(3.1416),
//                           child: const Icon(Icons.undo, color: Colors.white),
//                         )
//                       ],
//                     ),
//                     const Text(
//                       "المعاملات الاخيرة",
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                         fontSize: 20,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 20),
//                 child: transactions.isEmpty
//                     ? Container(
//                         height: 100,
//                         width: double.infinity,
//                         alignment: Alignment.center,
//                         decoration: BoxDecoration(
//                           color: const Color(0xff392f48),
//                           borderRadius: BorderRadius.circular(10),
//                           border: Border.all(
//                             color: const Color(0xff3e3852),
//                             width: 1.5,
//                           ),
//                         ),
//                         child: const Text(
//                           "لا توجد معاملات حالياً",
//                           style: TextStyle(color: Colors.white70),
//                         ),
//                       )
//                     : _LastTransactionCard(transaction: transactions.first),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

// class _LastTransactionCard extends StatelessWidget {
//   final TransactionModel transaction;

//   const _LastTransactionCard({required this.transaction});

//   @override
//   Widget build(BuildContext context) {
//     final isNegative = transaction.type == TransactionTypes.withdraw ||
//         transaction.type == TransactionTypes.transfer;

//     return Container(
//       height: 100,
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       decoration: BoxDecoration(
//         color: const Color(0xff392f48),
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(color: const Color(0xff3e3852), width: 1.5),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             "${isNegative ? '-' : '+'} ${formatMoney(transaction.amount)}",
//             style: TextStyle(
//               color: isNegative ? Colors.redAccent : Colors.greenAccent,
//               fontWeight: FontWeight.bold,
//               fontSize: 16,
//             ),
//           ),
//           Row(
//             children: [
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     transaction.title,
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     transaction.toWalletName ??
//                         transaction.fromWalletName ??
//                         '',
//                     style: const TextStyle(
//                       color: Colors.white70,
//                       fontSize: 12,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     formatTransactionDate(transaction.createdAt),
//                     style: const TextStyle(
//                       color: Colors.white54,
//                       fontSize: 10,
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(width: 12),
//               CircleAvatar(
//                 radius: 18,
//                 backgroundColor:
//                     (isNegative ? Colors.red : Colors.green).withOpacity(0.15),
//                 child: Icon(
//                   isNegative ? Icons.arrow_upward : Icons.arrow_downward,
//                   color: isNegative ? Colors.redAccent : Colors.greenAccent,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
