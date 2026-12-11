import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/umkm_provider.dart';
import 'screens/home_screen.dart';
import 'utils/konstanta.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => UmkmProvider()..muat(),
      child: const KepasarApp(),
    ),
  );
}

class KepasarApp extends StatelessWidget {
  const KepasarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kepasar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: kHijau,
          secondary: kKuning,
        ),
        scaffoldBackgroundColor: kKrem,
      ),
      home: const HomeScreen(),
    );
  }
}
