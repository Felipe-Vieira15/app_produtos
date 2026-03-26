class Produto {
  String id;
  String nome;
  double preco;
  String descricao;
  String urlImagem;

  Produto({
    required this.id,
    required this.nome,
    required this.preco,
    this.descricao = '',
    this.urlImagem = 'https://via.placeholder.com/150',
  });
}