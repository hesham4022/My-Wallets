import 'package:hive/hive.dart';

part 'transaction_model.g.dart';

class TransactionTypes {
  static const String incomeFromCard = 'income_from_card';
  static const String distribute = 'distribute';
  static const String transfer = 'transfer';
  static const String withdraw = 'withdraw';
}

@HiveType(typeId: 2)
class TransactionModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String type;

  @HiveField(2)
  double amount;

  @HiveField(3)
  String? fromCardName;

  @HiveField(4)
  String? fromWalletName;

  @HiveField(5)
  String? toWalletName;

  @HiveField(6)
  String note;

  @HiveField(7)
  DateTime createdAt;

  TransactionModel({
    required this.id,
    required this.type,
    required this.amount,
    this.fromCardName,
    this.fromWalletName,
    this.toWalletName,
    required this.note,
    required this.createdAt,
  });

  bool get isNegative =>
      type == TransactionTypes.withdraw || type == TransactionTypes.transfer;

  String get title {
    switch (type) {
      case TransactionTypes.incomeFromCard:
        return 'إضافة من بطاقة';
      case TransactionTypes.distribute:
        return 'توزيع على محفظة';
      case TransactionTypes.transfer:
        return 'نقل بين المحافظ';
      case TransactionTypes.withdraw:
        return 'سحب من محفظة';
      default:
        return 'معاملة';
    }
  }
}
