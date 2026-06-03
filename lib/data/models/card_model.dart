import 'package:hive/hive.dart';

part 'card_model.g.dart';

@HiveType(typeId: 0)
class CardModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String bankName;

  @HiveField(3)
  final String lastFourDigits;

  @HiveField(4)
  final double balance;

  @HiveField(5)
  final String colorHex;

  CardModel({
    required this.id,
    required this.name,
    required this.bankName,
    required this.lastFourDigits,
    required this.balance,
    required this.colorHex,
  });

  // Copia para gestor de estado con riverpod

  CardModel copyWith({
    String? id,
    String? name,
    String? bankName,
    String? lastFourDigits,
    double? balance,
    String? colorHex,
  }) {
    return CardModel(
      id: id ?? this.id,
      name: name ?? this.name,
      bankName: bankName ?? this.bankName,
      lastFourDigits: lastFourDigits ?? this.lastFourDigits,
      balance: balance ?? this.balance,
      colorHex: colorHex ?? this.colorHex,
    );
  }
}
