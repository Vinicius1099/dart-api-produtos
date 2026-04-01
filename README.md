# 📦 API de Produtos — Dart + SQLite

API RESTful desenvolvida em **Dart** com CRUD completo da entidade **Produto**, persistência em **SQLite** e autenticação via **token fixo**.

---

## 🚀 Tecnologias utilizadas

| Tecnologia | Papel |
|---|---|
| Dart 3.x | Linguagem principal |
| `shelf` | Framework HTTP |
| `shelf_router` | Roteamento |
| `sqlite3` | Banco de dados local |

---

## 📁 Estrutura do projeto

```
dart_api/
├── bin/
│   └── server.dart                  # Ponto de entrada — inicializa o servidor
├── lib/
│   ├── database/
│   │   └── database.dart            # Conexão SQLite + operações CRUD
│   ├── middleware/
│   │   └── auth_middleware.dart     # Middleware de autenticação por token
│   ├── models/
│   │   └── produto.dart             # Modelo da entidade Produto
│   └── routes/
│       └── produtos_routes.dart     # Definição das rotas CRUD
├── pubspec.yaml
└── README.md
```

---

## ⚙️ Como rodar o projeto

### 1. Pré-requisitos

- Dart SDK ≥ 3.0 instalado → https://dart.dev/get-dart
- SQLite instalado no sistema
  - Linux: `sudo apt install sqlite3`
  - macOS: `brew install sqlite3`
  - Windows: baixar em https://sqlite.org/download.html

### 2. Instalar dependências

```bash
dart pub get
```

### 3. Iniciar o servidor

```bash
dart run bin/server.dart
```

O servidor sobe em: `http://localhost:8080`

---

## 🔑 Autenticação

Todas as rotas sob `/api/` são protegidas por token.

Adicione o header em **toda** requisição protegida:

```
Authorization: 123
```

ou no formato Bearer:

```
Authorization: Bearer 123
```

Sem token ou com token errado → `401 Unauthorized`

---

## 📋 Endpoints

### ✅ Sem autenticação

| Método | Rota | Descrição |
|--------|------|-----------|
| GET | `/health` | Status da API |

### 🔒 Com autenticação (`Authorization: 123`)

| Método | Rota | Descrição |
|--------|------|-----------|
| POST | `/api/produtos` | Cadastrar novo produto |
| GET | `/api/produtos` | Listar todos os produtos |
| GET | `/api/produtos/:id` | Buscar produto por ID |
| PUT | `/api/produtos/:id` | Atualizar produto |
| DELETE | `/api/produtos/:id` | Remover produto |

---

## 📦 Modelo: Produto

```json
{
  "id":        1,
  "nome":      "Teclado Mecânico",
  "descricao": "Teclado com switches blue e RGB",
  "preco":     299.90,
  "estoque":   50,
  "categoria": "Periféricos"
}
```

---

## 🧪 Exemplos de uso (cURL)

### Verificar status
```bash
curl http://localhost:8080/health
```

### Cadastrar produto
```bash
curl -X POST http://localhost:8080/api/produtos \
  -H "Authorization: 123" \
  -H "Content-Type: application/json" \
  -d '{
    "nome": "Teclado Mecânico",
    "descricao": "Teclado com switches blue e RGB",
    "preco": 299.90,
    "estoque": 50,
    "categoria": "Periféricos"
  }'
```

### Listar todos
```bash
curl http://localhost:8080/api/produtos \
  -H "Authorization: 123"
```

### Buscar por ID
```bash
curl http://localhost:8080/api/produtos/1 \
  -H "Authorization: 123"
```

### Atualizar
```bash
curl -X PUT http://localhost:8080/api/produtos/1 \
  -H "Authorization: 123" \
  -H "Content-Type: application/json" \
  -d '{
    "nome": "Teclado Mecânico RGB",
    "descricao": "Teclado com switches red, silencioso",
    "preco": 349.90,
    "estoque": 35,
    "categoria": "Periféricos"
  }'
```

### Remover
```bash
curl -X DELETE http://localhost:8080/api/produtos/1 \
  -H "Authorization: 123"
```

### Teste sem token (deve retornar 401)
```bash
curl http://localhost:8080/api/produtos
```

---

## 🧩 Testando no Postman / Insomnia

1. Crie as requisições com base URL: `http://localhost:8080`
2. Em cada requisição protegida, adicione o header:
   - **Key:** `Authorization`
   - **Value:** `123`
3. Para POST e PUT, defina o body como **JSON raw**

---

## 📝 Códigos de resposta

| Status | Situação |
|--------|----------|
| 200 | Sucesso |
| 201 | Produto criado |
| 400 | JSON inválido ou ID não numérico |
| 401 | Token ausente ou inválido |
| 404 | Produto não encontrado |
| 422 | Campos obrigatórios faltando ou tipo errado |
