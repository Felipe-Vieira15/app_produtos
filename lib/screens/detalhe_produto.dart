import 'package:flutter/material.dart';
import '../models/produto.dart';

class DetalheProdutoScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final produto = ModalRoute.of(context)!.settings.arguments as Produto;

    return Scaffold(
      appBar: AppBar(
        title: Text(produto.nome),
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: () async {
              final editado = await Navigator.pushNamed(
                context, 
                '/cadastro', 
                arguments: produto
              );
              if (editado != null) Navigator.pop(context, editado);
            },
          ),
          IconButton(
            icon: Icon(Icons.delete),
            onPressed: () => Navigator.pop(context, 'delete'),
          ),
        ],
      ),
      body: Column(
        children: [
          Image.network(produto.urlImagem, height: 250, width: double.infinity, fit: BoxFit.cover),
          Padding(
            padding: EdgeInsets.all(16),
            child: Card(
              child: ListTile(
                title: Text('R\$ ${produto.preco.toStringAsFixed(2)}', 
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                subtitle: Text(produto.descricao),
              ),
            ),
          ),
        ],
      ),
    );
  }
}