import 'package:flutter/material.dart';
import '../models/produto.dart';

class CadastroProdutoScreen extends StatefulWidget {
  @override
  _CadastroProdutoScreenState createState() => _CadastroProdutoScreenState();
}

class _CadastroProdutoScreenState extends State<CadastroProdutoScreen> {
  final _nomeController = TextEditingController();
  final _precoController = TextEditingController();
  final _descController = TextEditingController();
  final _imgController = TextEditingController();
  Produto? _produtoExistente;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final arg = ModalRoute.of(context)?.settings.arguments;
    if (arg != null && arg is Produto && _produtoExistente == null) {
      _produtoExistente = arg;
      _nomeController.text = _produtoExistente!.nome;
      _precoController.text = _produtoExistente!.preco.toString();
      _descController.text = _produtoExistente!.descricao;
      _imgController.text = _produtoExistente!.urlImagem;
    }
  }

  void _salvar() {
    final nome = _nomeController.text;
    final preco = double.tryParse(_precoController.text) ?? 0.0;

    if (nome.isEmpty || preco <= 0) return;

    final produto = Produto(
      id: _produtoExistente?.id ?? DateTime.now().toString(),
      nome: nome,
      preco: preco,
      descricao: _descController.text,
      urlImagem: _imgController.text.isEmpty 
          ? 'https://via.placeholder.com/150' 
          : _imgController.text,
    );

    Navigator.pop(context, produto);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_produtoExistente == null ? 'Novo Produto' : 'Editar')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _nomeController, decoration: InputDecoration(labelText: 'Nome')),
            TextField(
              controller: _precoController,
              decoration: InputDecoration(labelText: 'Preço'),
              keyboardType: TextInputType.number,
            ),
            TextField(controller: _descController, decoration: InputDecoration(labelText: 'Descrição')),
            TextField(controller: _imgController, decoration: InputDecoration(labelText: 'URL da Imagem')),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _salvar, child: Text('Salvar'))
          ],
        ),
      ),
    );
  }
}