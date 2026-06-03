import 'package:hive_flutter/hive_flutter.dart';
import '../models/card_model.dart';
import '../models/category_model.dart';
import '../models/transaction_model.dart';

class HiveDatasource {
  //Cajas de hive
  static const String cardsBoxName = 'cards_box';
  static const String categoriesBoxName = 'categories_box';
  static const String transactionsBoxName = 'transactions_box';

  //Inicializacion de hive
  static Future<void> init() async {
    await Hive.initFlutter();

    //Registro de adaptadores
    Hive.registerAdapter(CardModelAdapter());
    Hive.registerAdapter(CategoryModelAdapter());
    Hive.registerAdapter(TransactionModelAdapter());
    Hive.registerAdapter(TransactionTypeAdapter());

    //Inicializacion cajas de hive
    await Future.wait([
      Hive.openBox<CardModel>(cardsBoxName),
      Hive.openBox<CategoryModel>(categoriesBoxName),
      Hive.openBox<TransactionModel>(transactionsBoxName),
    ]);

    //Categorias por defecto
    await _seedCategories();
  }

  //Categorias por defecto
  static Future<void> _seedCategories() async {
    final box = Hive.box<CategoryModel>(categoriesBoxName);
    if (box.isEmpty) {
      final defaultCategories = [
        CategoryModel(
          id: 'cat_1',
          name: 'Comida 🍔',
          iconName: 'fastfood',
          colorHex: 'FFFF9800',
        ),
        CategoryModel(
          id: 'cat_2',
          name: 'Gatos 🐱',
          iconName: 'pets',
          colorHex: 'FF9C27B0',
        ),
        CategoryModel(
          id: 'cat_3',
          name: 'Servicios 💡',
          iconName: 'electric_bolt',
          colorHex: 'FF2196F3',
        ),
        CategoryModel(
          id: 'cat_4',
          name: 'Entretenimiento 🎬',
          iconName: 'movie',
          colorHex: 'FFE91E63',
        ),
      ];

      for (var category in defaultCategories) {
        await box.put(category.id, category);
      }
    }
  }
}
