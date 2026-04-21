import 'package:first_task/cubits/app/app_cubit.dart';
import 'package:first_task/Fetuers/Home/pages/home_page.dart';
import 'package:first_task/Fetuers/celender/pages/calender_page.dart';
import 'package:first_task/Fetuers/details/pages/details_page.dart';
import 'package:first_task/Fetuers/wallets/pages/wallet_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NavBarPage extends StatefulWidget {
  const NavBarPage({super.key});

  @override
  State<NavBarPage> createState() => _NavBarPageState();
}

class _NavBarPageState extends State<NavBarPage> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = [
    HomePage(),
    WalletPage(),
    CalenderPage(),
    DetailsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppCubit, AppState>(
      listenWhen: (previous, current) => previous.error != current.error,
      listener: (context, state) {
        if (state.error != null && state.error!.isNotEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text(state.error!.replaceFirst('Exception: ', ''))),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xff262b45),
          centerTitle: true,
          title: const Text('مدّخر',
              style: TextStyle(fontWeight: FontWeight.bold)),
          actions: [
            IconButton(
              onPressed: () => context.read<AppCubit>().load(),
              icon: const Icon(Icons.refresh),
            )
          ],
        ),
        body: _pages[_selectedIndex],
        bottomNavigationBar: NavigationBar(
          backgroundColor: const Color(0xff262b45),
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            setState(() => _selectedIndex = index);
          },
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home), label: 'الرئيسية'),
            NavigationDestination(
                icon: Icon(Icons.account_balance_wallet), label: 'المحافظ'),
            NavigationDestination(
                icon: Icon(Icons.calendar_month), label: 'التقويم'),
            NavigationDestination(
                icon: Icon(Icons.analytics), label: 'التفاصيل'),
          ],
        ),
      ),
    );
  }
}
