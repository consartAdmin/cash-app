import 'dart:async';

import 'package:flutter/material.dart';

import 'access_gate.dart';
import 'access_service.dart';

import 'api_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ApiService.instance.load();
  await AccessService.instance.load();
  watchAccess();
  // Confere a chave na Consart sem segurar a abertura.
  unawaited(AccessService.instance.recheck());
  runApp(const CaixaApp());
}

ThemeData _theme(Brightness b) => ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF089FD2),
        brightness: b,
      ),
      useMaterial3: true,
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
        isDense: true,
      ),
    );

class CaixaApp extends StatelessWidget {
  const CaixaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: accessNavigator,
      title: 'CONSART Caixa',
      debugShowCheckedModeBanner: false,
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      home: startPage(),
    );
  }
}
