// lib/routes/produtos_routes.dart

import 'dart:convert';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';
import '../database/database.dart';
import '../models/produto.dart';

Router produtosRouter(Database db) {
  final router = Router();

  // ─── POST /produtos ────────────────────────────────────────────────────────
  router.post('/produtos', (Request req) async {
    final body = await req.readAsString();

    Map<String, dynamic> dados;
    try {
      dados = jsonDecode(body) as Map<String, dynamic>;
    } catch (_) {
      return _json({'erro': 'JSON inválido'}, 400);
    }

    if (!_camposValidos(dados)) {
      return _json({
        'erro': 'Campos obrigatórios: nome, descricao, preco (number), estoque (int), categoria'
      }, 422);
    }

    final produto = Produto(
      nome: dados['nome'] as String,
      descricao: dados['descricao'] as String,
      preco: (dados['preco'] as num).toDouble(),
      estoque: dados['estoque'] as int,
      categoria: dados['categoria'] as String,
    );

    final id = db.inserir(produto);
    return _json({'mensagem': 'Produto criado com sucesso', 'id': id}, 201);
  });

  // ─── GET /produtos ─────────────────────────────────────────────────────────
  router.get('/produtos', (Request req) async {
    final lista = db.listarTodos().map((p) => p.toMap()).toList();
    return _json({'produtos': lista, 'total': lista.length});
  });

  // ─── GET /produtos/:id ─────────────────────────────────────────────────────
  router.get('/produtos/<id>', (Request req, String id) async {
    final idInt = int.tryParse(id);
    if (idInt == null) return _json({'erro': 'ID inválido'}, 400);

    final produto = db.buscarPorId(idInt);
    if (produto == null) return _json({'erro': 'Produto não encontrado'}, 404);

    return _json(produto.toMap());
  });

  // ─── PUT /produtos/:id ─────────────────────────────────────────────────────
  router.put('/produtos/<id>', (Request req, String id) async {
    final idInt = int.tryParse(id);
    if (idInt == null) return _json({'erro': 'ID inválido'}, 400);

    final body = await req.readAsString();
    Map<String, dynamic> dados;
    try {
      dados = jsonDecode(body) as Map<String, dynamic>;
    } catch (_) {
      return _json({'erro': 'JSON inválido'}, 400);
    }

    if (!_camposValidos(dados)) {
      return _json({
        'erro': 'Campos obrigatórios: nome, descricao, preco (number), estoque (int), categoria'
      }, 422);
    }

    final produto = Produto(
      nome: dados['nome'] as String,
      descricao: dados['descricao'] as String,
      preco: (dados['preco'] as num).toDouble(),
      estoque: dados['estoque'] as int,
      categoria: dados['categoria'] as String,
    );

    final atualizado = db.atualizar(idInt, produto);
    if (!atualizado) return _json({'erro': 'Produto não encontrado'}, 404);

    return _json({'mensagem': 'Produto atualizado com sucesso'});
  });

  // ─── DELETE /produtos/:id ──────────────────────────────────────────────────
  router.delete('/produtos/<id>', (Request req, String id) async {
    final idInt = int.tryParse(id);
    if (idInt == null) return _json({'erro': 'ID inválido'}, 400);

    final deletado = db.deletar(idInt);
    if (!deletado) return _json({'erro': 'Produto não encontrado'}, 404);

    return _json({'mensagem': 'Produto removido com sucesso'});
  });

  return router;
}

// ─── Helpers ──────────────────────────────────────────────────────────────────

Response _json(Object body, [int status = 200]) => Response(
      status,
      body: jsonEncode(body),
      headers: {'Content-Type': 'application/json'},
    );

bool _camposValidos(Map<String, dynamic> d) =>
    d.containsKey('nome') &&
    d.containsKey('descricao') &&
    d.containsKey('preco') &&
    d['preco'] is num &&
    d.containsKey('estoque') &&
    d['estoque'] is int &&
    d.containsKey('categoria');
