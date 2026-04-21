part of 'app_cubit.dart';

enum AppStatus { initial, loading, success, failure }

class AppState {
  final AppStatus status;
  final List<CardModel> cards;
  final List<WalletModel> wallets;
  final List<TransactionModel> transactions;
  final String? error;

  const AppState({
    this.status = AppStatus.initial,
    this.cards = const [],
    this.wallets = const [],
    this.transactions = const [],
    this.error,
  });

  double get totalWalletBalance =>
      wallets.fold(0, (sum, wallet) => sum + wallet.balance);

  double get totalCardsBalance =>
      cards.fold(0, (sum, card) => sum + card.balance);

  double get totalIncome => transactions
      .where((tx) => tx.type == TransactionTypes.incomeFromCard)
      .fold(0, (sum, tx) => sum + tx.amount);

  WalletModel? get remainingWallet {
    try {
      return wallets.firstWhere((wallet) => wallet.isSystem);
    } catch (_) {
      return null;
    }
  }

  List<WalletModel> get userWallets =>
      wallets.where((wallet) => !wallet.isSystem).toList();

  double get totalTargetAmount =>
      wallets.fold(0, (sum, w) => sum + w.targetAmount);

  AppState copyWith({
    AppStatus? status,
    List<CardModel>? cards,
    List<WalletModel>? wallets,
    List<TransactionModel>? transactions,
    String? error,
  }) {
    return AppState(
      status: status ?? this.status,
      cards: cards ?? this.cards,
      wallets: wallets ?? this.wallets,
      transactions: transactions ?? this.transactions,
      error: error,
    );
  }
}
