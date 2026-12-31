import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/helpers/database_helper.dart';
import 'package:flutter_application_1/pages/cart.dart';
import 'package:flutter_application_1/pages/catalog.dart';
import 'package:flutter_application_1/pages/history.dart';
import 'package:flutter_application_1/pages/home.dart';
import 'package:flutter_application_1/pages/login.dart';
import 'package:flutter_application_1/pages/main.dart';
import 'package:flutter_application_1/pages/profile.dart';
import 'package:flutter_application_1/pages/register.dart';
import 'package:flutter_application_1/providers/cart_provider.dart';
import 'package:provider/provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    databaseFactory = databaseFactoryFfiWeb;
  }

  await DatabaseHelper.instance.database;

  runApp(
    ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: const PosApp(),
    ),
  );
}

class PosApp extends StatelessWidget {
  const PosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'POS Mandiri',
      home: const MainPage(),
      routes: {
        '/main': (_) => const MainPage(),
        '/home': (_) => const HomePage(),
        '/catalog': (_) => const CatalogPage(),
        '/cart': (_) => const CartPage(),
        '/history': (_) => const HistoryPage(),
        '/profile': (_) => const ProfilePage(),
        '/login': (_) => const LoginPage(),
        '/register': (_) => const RegisterPage(),
      },
    );
  }
}