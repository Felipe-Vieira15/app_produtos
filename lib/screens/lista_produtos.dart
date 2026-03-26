import 'package:flutter/material.dart';
import '../models/produto.dart';

class ListaProdutosScreen extends StatefulWidget {
  @override
  _ListaProdutosScreenState createState() => _ListaProdutosScreenState();
}

class _ListaProdutosScreenState extends State<ListaProdutosScreen> {
  List<Produto> produtos = [];

  void _abrirCadastro() async {
    final novoProduto = await Navigator.pushNamed(context, '/cadastro');

    if (novoProduto != null && novoProduto is Produto) {
      setState(() {
        produtos.add(novoProduto);
      });
    }
  }

  void _abrirDetalhes(int index) async {
    final resultado = await Navigator.pushNamed(
      context,
      '/detalhes',
      arguments: produtos[index],
    );

    if (resultado != null) {
      setState(() {
        if (resultado is Produto) {
          produtos[index] = resultado;
        } else if (resultado == 'delete') {
          produtos.removeAt(index);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Meus Produtos')),
      body: produtos.isEmpty
          ? Center(child: Text('Nenhum produto cadastrado.'))
          : ListView.builder(
              itemCount: produtos.length,
              itemBuilder: (ctx, i) {
                final p = produtos[i];
                return ListTile(
                  leading: CircleAvatar(backgroundImage: NetworkImage(p.urlImagem)),
                  title: Text(p.nome),
                  subtitle: Text('R\$ ${p.preco.toStringAsFixed(2)}'),
                  onTap: () => _abrirDetalhes(i),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: _abrirCadastro,
      ),
    );
  }
}