import 'package:hive/hive.dart';

part 'card_model.g.dart';

@HiveType(typeId: 0)
class CardModel extends HiveObject {
  @HiveField(0)
  double balance;

  @HiveField(1)
  String bank;

  @HiveField(2)
  String cardNumber;

  @HiveField(3)
  int color;

  CardModel({
    required double amount,
    required this.bank,
    required this.cardNumber,
    required this.color,
  }) : balance = amount;

  double get amount => balance;

  set amount(double value) => balance = value;

  CardModel copyWith({
    double? balance,
    String? bank,
    String? cardNumber,
    int? color,
  }) {
    return CardModel(
      amount: balance ?? this.balance,
      bank: bank ?? this.bank,
      cardNumber: cardNumber ?? this.cardNumber,
      color: color ?? this.color,
    );
  }
}
