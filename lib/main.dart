import 'package:flutter/material.dart';
import 'package:gerenciador_notas/screens/splash_screen.dart';
import 'package:provider/provider.dart';
import 'package:gerenciador_notas/providers/notas_providers.dart';

// main é o pontom de entrada do app
void main() {
  // run app coloca o primeiro widget na tela
  runApp(
    // create cria uma isntacia de notas prover para o app
    // quando nao for mais necessaria
    ChangeNotifierProvider(
      create: (context) => NotasProviders(),
      child: const GerenciadorNotasApp(),
    ),
  );
}

class GerenciadorNotasApp extends StatelessWidget {
  const GerenciadorNotasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gerenciador de Notas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
