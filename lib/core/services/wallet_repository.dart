import 'dart:math';

import 'package:first_task/models/card_model.dart';
import 'package:first_task/models/transaction_model.dart';
import 'package:first_task/models/wallet_model.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';

class WalletRepository {
  WalletRepository._();

  static final WalletRepository instance = WalletRepository._();

  Box<CardModel> get _cardsBox => Hive.box<CardModel>('cardsBox');
  Box<WalletModel> get _walletsBox => Hive.box<WalletModel>('walletsBox');
  Box<TransactionModel> get _transactionsBox =>
      Hive.box<TransactionModel>('transactionsBox');

  Future<void> seedDefaults() async {
    await _ensureIncomeRemainingWallet();
  }

  Future<void> _ensureIncomeRemainingWallet() async {
    final exists = _walletsBox.values.any((wallet) => wallet.isSystem);
    if (exists) {
      return;
    }

    await _walletsBox.add(
      WalletModel(
        id: _id(),
        name: 'Income Remaining',
        amount: 0,
        createdAt: DateTime.now().toIso8601String(),
        walletType: WalletTypes.system,
        progress: 0,
        colorValue: 0xFF757575,
        targetAmount: 0,
        isSystem: true,
      ),
    );
  }

  List<CardModel> getCards() => _cardsBox.values.toList().reversed.toList();

  List<WalletModel> getWallets() =>
      _walletsBox.values.toList().reversed.toList();

  List<TransactionModel> getTransactions() =>
      _transactionsBox.values.toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  WalletModel? get remainingWallet => _walletsBox.values.firstWhere(
        (wallet) => wallet.isSystem,
        orElse: () => WalletModel(
          id: _id(),
          name: 'Income Remaining',
          amount: 0,
          createdAt: DateTime.now().toIso8601String(),
          walletType: WalletTypes.system,
          progress: 0,
          colorValue: 0xFF757575,
          isSystem: true,
        ),
      );

  double get totalWalletBalance =>
      _walletsBox.values.fold(0, (sum, wallet) => sum + wallet.balance);

  double get totalCardsBalance =>
      _cardsBox.values.fold(0, (sum, card) => sum + card.balance);

  double get totalIncome => _transactionsBox.values
      .where((tx) => tx.type == TransactionTypes.incomeFromCard)
      .fold(0, (sum, tx) => sum + tx.amount);

  Future<void> addCard({
    required String bank,
    required String cardNumber,
    required double amount,
    required int color,
  }) async {
    await _cardsBox.add(
      CardModel(
        amount: amount,
        bank: bank,
        cardNumber: cardNumber,
        color: color,
      ),
    );
  }

  Future<void> addCardModel(CardModel card) async {
    await _cardsBox.add(card);
  }

  Future<void> addWallet({
    required String name,
    required String walletType,
    required int colorValue,
    double targetAmount = 0,
  }) async {
    await _walletsBox.add(
      WalletModel(
        id: _id(),
        name: name,
        amount: 0,
        createdAt: DateTime.now().toIso8601String(),
        walletType: walletType,
        progress: 0,
        colorValue: colorValue,
        targetAmount: targetAmount,
      ),
    );
  }

  Future<void> addWalletModel(WalletModel wallet) async {
    await _walletsBox.add(wallet);
  }

  Future<void> transferFromCardToRemaining({
    required int cardKey,
    required double amount,
  }) async {
    final card = _cardsBox.get(cardKey);
    final incomeWallet = _findSystemWallet();
    if (card == null) throw Exception('البطاقة غير موجودة');
    if (amount <= 0) throw Exception('المبلغ لازم يكون أكبر من صفر');
    if (card.balance < amount) throw Exception('رصيد البطاقة غير كافٍ');

    card.balance -= amount;
    incomeWallet.balance += amount;

    await card.save();
    await incomeWallet.save();

    await _transactionsBox.add(
      TransactionModel(
        id: _id(),
        type: TransactionTypes.incomeFromCard,
        amount: amount,
        fromCardName: card.bank,
        toWalletName: incomeWallet.name,
        note: 'تمت إضافة مبلغ من البطاقة إلى رصيد غير موزع',
        createdAt: DateTime.now(),
      ),
    );
  }

  Future<void> distributeFromRemaining({
    required int walletKey,
    required double amount,
  }) async {
    final incomeWallet = _findSystemWallet();
    final targetWallet = _walletsBox.get(walletKey);

    if (targetWallet == null) throw Exception('المحفظة غير موجودة');
    if (targetWallet.isSystem) {
      throw Exception('لا يمكن التوزيع إلى محفظة النظام');
    }
    if (amount <= 0) throw Exception('المبلغ لازم يكون أكبر من صفر');
    if (incomeWallet.balance < amount) throw Exception('الرصيد غير الموزع غير كافٍ');

    incomeWallet.balance -= amount;
    targetWallet.balance += amount;

    await incomeWallet.save();
    await targetWallet.save();

    await _transactionsBox.add(
      TransactionModel(
        id: _id(),
        type: TransactionTypes.distribute,
        amount: amount,
        fromWalletName: incomeWallet.name,
        toWalletName: targetWallet.name,
        note: 'تم توزيع مبلغ من الرصيد غير الموزع',
        createdAt: DateTime.now(),
      ),
    );
  }

  Future<void> transferBetweenWallets({
    required int fromWalletKey,
    required int toWalletKey,
    required double amount,
  }) async {
    final fromWallet = _walletsBox.get(fromWalletKey);
    final toWallet = _walletsBox.get(toWalletKey);

    if (fromWallet == null || toWallet == null) {
      throw Exception('المحفظة غير موجودة');
    }
    if (fromWalletKey == toWalletKey) {
      throw Exception('اختر محافظتين مختلفتين');
    }
    if (amount <= 0) throw Exception('المبلغ لازم يكون أكبر من صفر');
    if (fromWallet.balance < amount) throw Exception('رصيد المحفظة المرسلة غير كافٍ');

    fromWallet.balance -= amount;
    toWallet.balance += amount;

    await fromWallet.save();
    await toWallet.save();

    await _transactionsBox.add(
      TransactionModel(
        id: _id(),
        type: TransactionTypes.transfer,
        amount: amount,
        fromWalletName: fromWallet.name,
        toWalletName: toWallet.name,
        note: 'نقل بين المحافظ',
        createdAt: DateTime.now(),
      ),
    );
  }

  Future<void> withdrawFromWallet({
    required int walletKey,
    required double amount,
  }) async {
    final wallet = _walletsBox.get(walletKey);
    if (wallet == null) throw Exception('المحفظة غير موجودة');
    if (wallet.isSystem) throw Exception('لا يمكن السحب من محفظة النظام');
    if (amount <= 0) throw Exception('المبلغ لازم يكون أكبر من صفر');
    if (wallet.balance < amount) throw Exception('رصيد المحفظة غير كافٍ');

    wallet.balance -= amount;
    await wallet.save();

    await _transactionsBox.add(
      TransactionModel(
        id: _id(),
        type: TransactionTypes.withdraw,
        amount: amount,
        fromWalletName: wallet.name,
        note: 'سحب من المحفظة',
        createdAt: DateTime.now(),
      ),
    );
  }

  Future<void> deleteWallet(int walletKey) async {
    final wallet = _walletsBox.get(walletKey);
    if (wallet == null) return;
    if (wallet.isSystem) throw Exception('لا يمكن حذف محفظة النظام');
    if (wallet.balance > 0) {
      throw Exception('افرغ المحفظة أولاً أو انقل رصيدها قبل الحذف');
    }
    await _walletsBox.delete(walletKey);
  }

  Future<void> deleteCard(int cardKey) async {
    final card = _cardsBox.get(cardKey);
    if (card == null) return;
    if (card.balance > 0) {
      throw Exception('لا يمكن حذف بطاقة فيها رصيد');
    }
    await _cardsBox.delete(cardKey);
  }

  Map<DateTime, List<TransactionModel>> transactionsByDay() {
    final grouped = <DateTime, List<TransactionModel>>{};
    for (final tx in getTransactions()) {
      final day = DateTime(tx.createdAt.year, tx.createdAt.month, tx.createdAt.day);
      grouped.putIfAbsent(day, () => []);
      grouped[day]!.add(tx);
    }
    return grouped;
  }

  WalletModel _findSystemWallet() {
    return _walletsBox.values.firstWhere((wallet) => wallet.isSystem);
  }

  String _id() {
    final now = DateTime.now().microsecondsSinceEpoch;
    final random = Random().nextInt(9999);
    return '$now-$random';
  }

  String formatMoney(double value) {
    final formatter = NumberFormat.currency(
      locale: 'ar_EG',
      symbol: 'ج.م',
      decimalDigits: 2,
    );
    return formatter.format(value);
  }
}
