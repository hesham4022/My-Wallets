import 'package:first_task/cubits/app/app_cubit.dart';
import 'package:first_task/models/card_model.dart';
import 'package:first_task/models/transaction_model.dart';
import 'package:first_task/models/wallet_model.dart';
import 'package:first_task/Fetuers/nav_bar/pages/nav_bar_screen.dart';
import 'package:first_task/core/services/wallet_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await initializeDateFormatting('ar');

  Hive.registerAdapter(CardModelAdapter());
  Hive.registerAdapter(WalletModelAdapter());
  Hive.registerAdapter(TransactionModelAdapter());

  await Hive.openBox<CardModel>('cardsBox');
  await Hive.openBox<WalletModel>('walletsBox');
  await Hive.openBox<TransactionModel>('transactionsBox');

  await WalletRepository.instance.seedDefaults();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: WalletRepository.instance,
      child: BlocProvider(
        create: (context) => AppCubit(context.read<WalletRepository>())..load(),
        child: MaterialApp(
          locale: const Locale('ar', 'EG'),
          supportedLocales: const [Locale('ar', 'EG'), Locale('en', 'US')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.dark,
            scaffoldBackgroundColor: const Color(0xff1d2033),
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xff4f80ff),
              brightness: Brightness.dark,
            ),
            fontFamily: 'Cairo',
          ),
          home: const NavBarPage(),
        ),
      ),
    );
  }
}
