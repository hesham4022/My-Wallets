import 'package:first_task/cubits/app/app_cubit.dart';
import 'package:first_task/core/helper.dart';
import 'package:first_task/Fetuers/Home/pages/myCards.dart';
import 'package:first_task/Fetuers/Home/pages/my_wallets_InHomePage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppState>(
      builder: (context, state) {
        final remaining = state.remainingWallet?.balance ?? 0;
        return SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: const Color(0xff262b45),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text('الرصيد الإجمالي',
                              textAlign: TextAlign.right,
                              style: TextStyle(color: Colors.white70)),
                          const SizedBox(height: 8),
                          Text(
                            formatMoney(state.totalWalletBalance),
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: _SummaryTile(
                                  title: 'الدخل الإجمالي',
                                  value: formatMoney(state.totalIncome),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _SummaryTile(
                                  title: 'غير موزع',
                                  value: formatMoney(remaining),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: const Color(0xff262b45),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: TabBar(
                        controller: _tabController,
                        indicator: BoxDecoration(
                          color: const Color(0xff4f80ff),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        tabs: const [
                          Tab(text: 'محافظي'),
                          Tab(text: 'بطاقاتي'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: const [MyWalletsInhomepage(), Mycards()],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SummaryTile extends StatelessWidget {
  const _SummaryTile({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xff1f2338),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(title, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 8),
          Text(value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style:
                  const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
        ],
      ),
    );
  }
}

// import 'package:first_task/Fetuers/Home/pages/myCards.dart';
// import 'package:first_task/Fetuers/Home/pages/my_wallets_InHomePage.dart';
// import 'package:first_task/cubits/cubit/card_cubit/card_cubit.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   bool showWallets = true;

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         SizedBox(height: 20),
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 15),
//           child: Container(
//             padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
//             height: 70,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(40),
//               color: const Color(0xff292a3f),
//             ),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: _TopTabItem(
//                     title: "بطاقاتي",
//                     selected: !showWallets,
//                     onTap: () => setState(() => showWallets = false),
//                   ),
//                 ),
//                 Expanded(
//                   child: _TopTabItem(
//                     title: "محافظي",
//                     selected: showWallets,
//                     onTap: () => setState(() => showWallets = true),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//         const SizedBox(height: 10),
//         Expanded(
//           child: AnimatedSwitcher(
//             duration: const Duration(milliseconds: 250),
//             child: showWallets
//                 ? const MyWalletsInhomepage(key: ValueKey('wallets'))
//                 : BlocProvider(
//                     create: (context) => CardCubit(),
//                     child: const Mycards(key: ValueKey('cards')),
//                   ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _TopTabItem extends StatelessWidget {
//   final String title;
//   final bool selected;
//   final VoidCallback onTap;

//   const _TopTabItem({
//     required this.title,
//     required this.selected,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 220),
//         curve: Curves.easeInOut,
//         decoration: BoxDecoration(
//           color: selected ? const Color(0xff56567a) : Colors.transparent,
//           borderRadius: BorderRadius.circular(40),
//           boxShadow: selected
//               ? [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(.25),
//                     blurRadius: 8,
//                     offset: const Offset(0, 4),
//                   ),
//                 ]
//               : null,
//         ),
//         alignment: Alignment.center,
//         child: Text(
//           title,
//           style: const TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//             fontSize: 22,
//           ),
//         ),
//       ),
//     );
//   }
// }
