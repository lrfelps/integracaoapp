import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:integracao/screens/home_screen.dart';
import 'package:integracao/screens/loja_form_screen.dart';
import 'package:integracao/screens/loja_list_screen.dart';
import 'package:integracao/screens/produto_list_screen.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Produto',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/',
      //rota inicial
      getPages: [
        GetPage(name: '/', page: () => MyHomePage(title: 'home')),
        GetPage(name: '/produtos', page: () => ProdutoListScreen()),
        GetPage(name: '/lojas', page: () => LojaListScreen()),
        GetPage(name: '/lojaForm', page: () => FormLojaScreen(title: 'Formulário Loja')),

      ],
    );
  }
}

