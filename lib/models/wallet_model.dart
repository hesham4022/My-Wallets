import 'package:hive/hive.dart';

part 'wallet_model.g.dart';

class WalletTypes {
  static const String spending = 'spending';
  static const String savings = 'savings';
  static const String goal = 'goal';
  static const String system = 'system';
}

@HiveType(typeId: 1)
class WalletModel extends HiveObject {
  @HiveField(0)
  String? id;

  @HiveField(1)
  String name;

  @HiveField(2)
  double balance;

  @HiveField(3)
  String createdAt;

  @HiveField(4)
  String walletType;

  @HiveField(5)
  double legacyProgress;

  @HiveField(6)
  int colorValue;

  @HiveField(7)
  String? iconName;

  @HiveField(8)
  double targetAmount;

  @HiveField(9)
  bool isSystem;

  WalletModel({
    this.id,
    required this.name,
    required double amount,
    required this.createdAt,
    required this.walletType,
    double progress = 0,
    required this.colorValue,
    this.iconName,
    this.targetAmount = 0,
    this.isSystem = false,
  })  : balance = amount,
        legacyProgress = progress;

  double get amount => balance;

  set amount(double value) => balance = value;

  double get progress {
    if (targetAmount <= 0) {
      return legacyProgress;
    }
    final result = (balance / targetAmount) * 100;
    if (result.isNaN || result.isInfinite) {
      return 0;
    }
    return result.clamp(0, 100).toDouble();
  }

  WalletModel copyWith({
    String? id,
    String? name,
    double? balance,
    String? createdAt,
    String? walletType,
    double? progress,
    int? colorValue,
    String? iconName,
    double? targetAmount,
    bool? isSystem,
  }) {
    return WalletModel(
      id: id ?? this.id,
      name: name ?? this.name,
      amount: balance ?? this.balance,
      createdAt: createdAt ?? this.createdAt,
      walletType: walletType ?? this.walletType,
      progress: progress ?? legacyProgress,
      colorValue: colorValue ?? this.colorValue,
      iconName: iconName ?? this.iconName,
      targetAmount: targetAmount ?? this.targetAmount,
      isSystem: isSystem ?? this.isSystem,
    );
  }
}
