// lib/database/database.dart

import 'dart:io';
import 'package:sqlite3/sqlite3.dart' as sqlite3;
import '../models/produto.dart';

class Database {
  late final sqlite3.Database _db;

  Database() {
    final dbPath = '${Directory.current.path}/produtos.db';
    _db = sqlite3.sqlite3.open(dbPath);
    _criarTabela();
  }

  void _criarTabela() {
    _db.execute('''
      CREATE TABLE IF NOT EXISTS produtos (
        id        INTEGER PRIMARY KEY AUTOINCREMENT,
        nome      TEXT    NOT NULL,
        descricao TEXT    NOT NULL,
        preco     REAL    NOT NULL,
        estoque   INTEGER NOT NULL,
        categoria TEXT    NOT NULL
      )
    ''');
  }

  // CREATE
  int inserir(Produto produto) {
    _db.execute(
      'INSERT INTO produtos (nome, descricao, preco, estoque, categoria) VALUES (?, ?, ?, ?, ?)',
      [produto.nome, produto.descricao, produto.preco, produto.estoque, produto.categoria],
    );
    return _db.lastInsertRowId;
  }

  // READ ALL
  List<Produto> listarTodos() {
    final result = _db.select('SELECT * FROM produtos');
    return result
        .map((row) => Produto.fromMap(Map<String, dynamic>.from(row)))
        .toList();
  }

  // READ BY ID
  Produto? buscarPorId(int id) {
    final result = _db.select('SELECT * FROM produtos WHERE id = ?', [id]);
    if (result.isEmpty) return null;
    return Produto.fromMap(Map<String, dynamic>.from(result.first));
  }

  // UPDATE
  bool atualizar(int id, Produto produto) {
    _db.execute(
      'UPDATE produtos SET nome = ?, descricao = ?, preco = ?, estoque = ?, categoria = ? WHERE id = ?',
      [produto.nome, produto.descricao, produto.preco, produto.estoque, produto.categoria, id],
    );
    return _db.updatedRows > 0;
  }

  // DELETE
  bool deletar(int id) {
    _db.execute('DELETE FROM produtos WHERE id = ?', [id]);
    return _db.updatedRows > 0;
  }

  void fechar() => _db.dispose();
}
