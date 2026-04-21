// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_model.dart';

class WalletModelAdapter extends TypeAdapter<WalletModel> {
  @override
  final int typeId = 1;

  @override
  WalletModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return WalletModel(
      id: fields[0] as String?,
      name: fields[1] as String,
      amount: (fields[2] as num).toDouble(),
      createdAt: fields[3] as String,
      walletType: fields[4] as String,
      progress: fields[5] == null ? 0 : (fields[5] as num).toDouble(),
      colorValue: fields[6] as int,
      iconName: fields[7] as String?,
      targetAmount: fields[8] == null ? 0 : (fields[8] as num).toDouble(),
      isSystem: fields[9] == null ? false : fields[9] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, WalletModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.balance)
      ..writeByte(3)
      ..write(obj.createdAt)
      ..writeByte(4)
      ..write(obj.walletType)
      ..writeByte(5)
      ..write(obj.legacyProgress)
      ..writeByte(6)
      ..write(obj.colorValue)
      ..writeByte(7)
      ..write(obj.iconName)
      ..writeByte(8)
      ..write(obj.targetAmount)
      ..writeByte(9)
      ..write(obj.isSystem);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WalletModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
