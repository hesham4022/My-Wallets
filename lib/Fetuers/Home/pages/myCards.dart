import 'package:first_task/cubits/app/app_cubit.dart';
import 'package:first_task/Fetuers/Home/widgets/button_sheet.dart';
import 'package:first_task/core/helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Mycards extends StatelessWidget {
  const Mycards({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
            children: [
              const SizedBox(height: 8),
              if (state.cards.isEmpty)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xff262b45),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Text(
                    'لا توجد بطاقات حالياً',
                    textAlign: TextAlign.center,
                  ),
                )
              else
                ...state.cards.map(
                  (card) => Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Color(card.color),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(card.bank,
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        Text(formatMoney(card.balance),
                            style: const TextStyle(
                                fontSize: 22, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text(card.cardNumber,
                            style: const TextStyle(color: Colors.white70)),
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
                builder: (_) => const AddBottomsheet(),
              );
            },
            label: const Text('إضافة بطاقة'),
            icon: const Icon(Icons.add),
          ),
        );
      },
    );
  }
}
// import 'package:first_task/Fetuers/Home/widgets/button_sheet.dart';
// import 'package:first_task/Fetuers/Home/widgets/wallet_card.dart';
// import 'package:first_task/cubits/cubit/card_cubit/card_cubit.dart';
// import 'package:first_task/core/helper.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class Mycards extends StatefulWidget {
//   const Mycards({super.key});

//   @override
//   State<Mycards> createState() => _MycardsState();
// }

// class _MycardsState extends State<Mycards> {
//   @override
//   void initState() {
//     super.initState();
//     context.read<CardCubit>().fetchAllCards();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xff2d2d49),
//       body: Column(
//         children: [
//           const SizedBox(height: 10),
//           const Center(
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(
//                   "انقر مرتين على البطاقة لتحديدها",
//                   style: TextStyle(color: Colors.white),
//                 ),
//                 SizedBox(width: 8),
//                 Icon(Icons.touch_app, color: Colors.white),
//               ],
//             ),
//           ),
//           const SizedBox(height: 5),
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 12),
//               child: BlocBuilder<CardCubit, CardState>(
//                 builder: (context, state) {
//                   if (state is CardSuccessState) {
//                     final cards = state.cards;
//                     if (cards.isEmpty) {
//                       return const Center(
//                         child: Text(
//                           "لا توجد بطاقات حالياً",
//                           style: TextStyle(color: Colors.white),
//                         ),
//                       );
//                     }
//                     return ListView.builder(
//                       itemCount: cards.length,
//                       itemBuilder: (context, index) {
//                         final card = cards[index];
//                         return Padding(
//                           padding: const EdgeInsets.only(bottom: 10),
//                           child: WalletCard(
//                             color: Color(card.color),
//                             amount: formatMoney(card.amount),
//                             bank: card.bank,
//                             cardNumber: card.cardNumber,
//                             card: card,
//                           ),
//                         );
//                       },
//                     );
//                   }

//                   return const Center(
//                     child: CircularProgressIndicator(),
//                   );
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           showModalBottomSheet(
//             context: context,
//             isScrollControlled: true,
//             builder: (context) => const AddBottomsheet(),
//           );
//         },
//         backgroundColor: Colors.blueAccent,
//         child: const Icon(Icons.add),
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
//     );
//   }
// }
