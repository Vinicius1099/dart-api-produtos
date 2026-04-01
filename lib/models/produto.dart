// lib/models/produto.dart

class Produto {
  final int? id;
  final String nome;
  final String descricao;
  final double preco;
  final int estoque;
  final String categoria;

  Produto({
    this.id,
    required this.nome,
    required this.descricao,
    required this.preco,
    required this.estoque,
    required this.categoria,
  });

  factory Produto.fromMap(Map<String, dynamic> map) {
    return Produto(
      id: map['id'] as int?,
      nome: map['nome'] as String,
      descricao: map['descricao'] as String,
      preco: (map['preco'] as num).toDouble(),
      estoque: map['estoque'] as int,
      categoria: map['categoria'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'nome': nome,
      'descricao': descricao,
      'preco': preco,
      'estoque': estoque,
      'categoria': categoria,
    };
  }
}
