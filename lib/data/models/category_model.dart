import 'package:hive/hive.dart';

part 'category_model.g.dart';

@HiveType(typeId: 1)
class CategoryModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String iconName;

  @HiveField(3)
  final String colorHex;

  CategoryModel({
    required this.id,
    required this.name,
    required this.iconName,
    required this.colorHex,
  });
}
