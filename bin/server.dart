// bin/server.dart

import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'package:shelf_router/shelf_router.dart';
import '../lib/database/database.dart';
import '../lib/middleware/auth_middleware.dart';
import '../lib/routes/produtos_routes.dart';

void main() async {
  final db = Database();

  final router = Router();

  // Rota de saúde pública (sem autenticação)
  router.get('/health', (Request req) async {
    return Response.ok(
      '{"status": "ok", "mensagem": "API de Produtos rodando!"}',
      headers: {'Content-Type': 'application/json'},
    );
  });

  // Rotas protegidas pelo middleware de autenticação
  final rotasProtegidas = Pipeline()
      .addMiddleware(authMiddleware())
      .addHandler(produtosRouter(db).call);

  router.mount('/api/', rotasProtegidas);

  final handler = Pipeline()
      .addMiddleware(logRequests())
      .addHandler(router.call);

  final server = await io.serve(handler, '0.0.0.0', 8080);
  print('✅  Servidor rodando em http://${server.address.host}:${server.port}');
  print('📦  Entidade: Produtos');
  print('🔑  Token de autenticação: 123');
  print('');
  print('Rotas disponíveis:');
  print('  GET    /health              → status da API (sem token)');
  print('  POST   /api/produtos        → cadastrar produto');
  print('  GET    /api/produtos        → listar todos');
  print('  GET    /api/produtos/:id    → buscar por ID');
  print('  PUT    /api/produtos/:id    → atualizar');
  print('  DELETE /api/produtos/:id    → remover');
}
