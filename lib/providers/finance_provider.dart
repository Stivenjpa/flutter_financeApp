import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../data/datasource/hive_datasource.dart';
import '../data/models/card_model.dart';

//Estado de tarjetas
class FinanceNotifier extends StateNotifier<List<CardModel>> {
  FinanceNotifier() : super([]) {
    _loadCards();
  }

  //LLamado a caja
  final Box<CardModel> _cardsBox = Hive.box<CardModel>(
    HiveDatasource.cardsBoxName,
  );

  //Inicializacion de tarjetas
  void _loadCards() {
    //Lista de tarjetas
    state = _cardsBox.values.toList();
  }

  //Agregar tarjeta
  Future<void> addCard(CardModel newCard) async {
    //Guardamos en hive
    await _cardsBox.put(newCard.id, newCard);

    //Actualizamos el estado de riverpod
    state = [...state, newCard];
  }

  //Elimina tarjeta por ID
  Future<void> deleteCard(String cardId) async {
    await _cardsBox.delete(cardId);
    state = state.where((card) => card.id != cardId).toList();
  }
}

final financeProvider = StateNotifierProvider<FinanceNotifier, List<CardModel>>(
  (ref) {
    return FinanceNotifier();
  },
);
