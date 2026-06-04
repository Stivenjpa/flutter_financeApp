import 'package:flutter/material.dart';
import 'package:flutter_finance/data/models/card_model.dart';
import 'package:flutter_finance/ui/widgets/credit_cart_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'data/datasource/hive_datasource.dart';
import 'providers/finance_provider.dart';

void main() async {
  //Espera canales de nativos de telefono
  WidgetsFlutterBinding.ensureInitialized();

  //Inicializacion de hive
  await HiveDatasource.init();

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Finance App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: HomeScreenTest(),
    );
  }
}

class HomeScreenTest extends ConsumerWidget {
  const HomeScreenTest({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //Lista de tarjetas
    final cards = ref.watch(financeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('FinanceApp(Hive + Riverpod)')),
      body: cards.isEmpty
          ? const Center(child: Text('No hay tarjetas guardadas'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cards.length,
              itemBuilder: (context, index) {
                final card = cards[index];
                // 🌟 Reemplazamos el ListTile por nuestro componente estilizado
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Center(child: CreditCardWidget(card: card)),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final testCard = CardModel(
            id: DateTime.now().toString(),
            name: 'Tarjeta Oro',
            bankName: 'Bancolombia',
            lastFourDigits: '4321',
            balance: 1500.00,
            colorHex: '0xFFD4AF37',
          );
          // Guardamos la tarjeta en hive
          ref.read(financeProvider.notifier).addCard(testCard);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
