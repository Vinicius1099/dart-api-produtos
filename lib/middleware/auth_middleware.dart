// lib/middleware/auth_middleware.dart

import 'package:shelf/shelf.dart';

const _tokenEsperado = '123';

/// Middleware de autenticação.
/// Aceita:
///   Authorization: 123
///   Authorization: Bearer 123
Middleware authMiddleware() {
  return (Handler innerHandler) {
    return (Request request) async {
      final authHeader = request.headers['authorization'] ??
          request.headers['Authorization'] ??
          '';

      final token = authHeader.startsWith('Bearer ')
          ? authHeader.substring(7).trim()
          : authHeader.trim();

      if (token != _tokenEsperado) {
        return Response(
          401,
          body: '{"erro": "Acesso negado. Token inválido ou ausente."}',
          headers: {'Content-Type': 'application/json'},
        );
      }

      return await innerHandler(request);
    };
  };
}
