import 'package:flutter/material.dart';
import 'screens/lista_produtos.dart';
import 'screens/cadastro_produtos.dart';
import 'screens/detalhe_produto.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App Produtos',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => ListaProdutosScreen(),
        '/cadastro': (context) => CadastroProdutoScreen(),
        '/detalhes': (context) => DetalheProdutoScreen(),
      },
    );
  }
}