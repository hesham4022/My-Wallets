import 'package:bloc/bloc.dart';
import 'package:first_task/models/card_model.dart';
import 'package:first_task/models/transaction_model.dart';
import 'package:first_task/models/wallet_model.dart';
import 'package:first_task/core/services/wallet_repository.dart';

part 'app_state.dart';

class AppCubit extends Cubit<AppState> {
  AppCubit(this._repository) : super(const AppState());

  final WalletRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(status: AppStatus.loading, error: null));
    try {
      await _repository.seedDefaults();
      emit(
        state.copyWith(
          status: AppStatus.success,
          cards: _repository.getCards(),
          wallets: _repository.getWallets(),
          transactions: _repository.getTransactions(),
          error: null,
        ),
      );
    } catch (e) {
      emit(state.copyWith(status: AppStatus.failure, error: e.toString()));
    }
  }

  // Future<void> addCard({
  //   required String bank,
  //   required String cardNumber,
  //   required double amount,
  //   required int color,
  // }) async {
  //   await _wrap(() => _repository.addCard(
  //         bank: bank,
  //         cardNumber: cardNumber,
  //         amount: amount,
  //         color: color,
  //       ));
  // }

  Future<void> addCard({
    required String bank,
    required String cardNumber,
    required double amount,
    required int color,
  }) async {
    await _wrap(() async {
      await _repository.addCard(
        bank: bank,
        cardNumber: cardNumber,
        amount: amount,
        color: color,
      );

      emit(state.copyWith(
        cards: _repository.getCards(),
        wallets: _repository.getWallets(),
        transactions: _repository.getTransactions(),
      ));
    });
  }

  Future<void> addWallet({
    required String name,
    required String walletType,
    required int colorValue,
    double targetAmount = 0,
  }) async {
    await _wrap(() => _repository.addWallet(
          name: name,
          walletType: walletType,
          colorValue: colorValue,
          targetAmount: targetAmount,
        ));
  }

  Future<void> transferFromCardToRemaining({
    required int cardKey,
    required double amount,
  }) async {
    await _wrap(() => _repository.transferFromCardToRemaining(
          cardKey: cardKey,
          amount: amount,
        ));
  }

  Future<void> distributeFromRemaining({
    required int walletKey,
    required double amount,
  }) async {
    await _wrap(() => _repository.distributeFromRemaining(
          walletKey: walletKey,
          amount: amount,
        ));
  }

  Future<void> transferBetweenWallets({
    required int fromWalletKey,
    required int toWalletKey,
    required double amount,
  }) async {
    await _wrap(() => _repository.transferBetweenWallets(
          fromWalletKey: fromWalletKey,
          toWalletKey: toWalletKey,
          amount: amount,
        ));
  }

  Future<void> withdrawFromWallet({
    required int walletKey,
    required double amount,
  }) async {
    await _wrap(() => _repository.withdrawFromWallet(
          walletKey: walletKey,
          amount: amount,
        ));
  }

  Future<void> deleteWallet(int walletKey) async {
    await _wrap(() => _repository.deleteWallet(walletKey));
  }

  Future<void> deleteCard(int cardKey) async {
    await _wrap(() => _repository.deleteCard(cardKey));
  }

  Future<void> _wrap(Future<void> Function() action) async {
    try {
      await action();
      await load();
    } catch (e) {
      emit(state.copyWith(status: AppStatus.failure, error: e.toString()));
      await load();
    }
  }
}
