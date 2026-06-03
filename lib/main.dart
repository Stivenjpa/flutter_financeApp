import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'data/datasource/hive_datasource.dart'; // 👈 Importamos tu nuevo datasource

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
      title: 'Finance Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const Scaffold(body: Center(child: Text('Inicializacion exitosa'))),
    );
  }
}
