# mcp_api_codegen

An MCP server that turns live API responses into Dart data classes.

You give your AI client a base URL, a way to sign in and a list of routes. The server signs in, calls each route with the token, reads the JSON that comes back and returns Dart classes with `fromJson` and `toJson`.

## Requirements

- Dart SDK 3.12.2 or newer
- An MCP client that can start a server over stdio, such as Claude Code or Claude Desktop

## Install

```sh
git clone https://github.com/EsinShadrach/mcp_api_codegen.git
cd mcp_api_codegen
dart pub get
dart compile exe bin/mcp_api_codegen.dart -o build/mcp-api-codegen
```

To run it without compiling:

```sh
dart run bin/mcp_api_codegen.dart
```

The server talks over stdin and stdout, so it waits quietly until a client connects. Progress messages go to stderr.

## Connect it to a client

**Claude Code**

```sh
claude mcp add api-codegen -- /absolute/path/to/mcp_api_codegen/build/mcp-api-codegen
```

**Claude Desktop**, in `claude_desktop_config.json`:

```json
{
  "mcpServers": {
    "api-codegen": {
      "command": "/absolute/path/to/mcp_api_codegen/build/mcp-api-codegen"
    }
  }
}
```

## The tool

The server has one tool, `generate_api_client`.

| Argument | Required | What it is |
| --- | --- | --- |
| `baseUrl` | Yes | Base URL of the API |
| `routes` | Yes | The routes to call, described below |
| `auth` | No | How to get a token before calling the routes |

Each item in `routes`:

| Field | Required | What it is |
| --- | --- | --- |
| `path` | Yes | Route path, including any query string |
| `method` | No | `GET` (default), `POST`, `PUT`, `PATCH` or `DELETE` |
| `className` | No | Name for the top class. Without it, the name comes from the path |
| `headers` | No | Extra headers for this route |
| `body` | No | JSON body for `POST`, `PUT` and `PATCH` |
| `responseKey` | No | Dot-separated path to the part of the response you want, such as `data.users` |

`auth`:

| Field | Required | What it is |
| --- | --- | --- |
| `route` | Yes | Path of the sign-in route |
| `tokenPath` | Yes | Dot-separated path to the token in the response, such as `data.token` |
| `method` | No | `POST` by default |
| `credentials` | No | JSON body to send to the sign-in route |
| `headers` | No | Extra headers for the sign-in request |

The token is sent to every route as `Authorization: Bearer <token>`.

If one route fails, its place in the output holds a comment with the error and the other routes still run.

## Example

The repository has a mock API to try it on. Start it in a second terminal:

```sh
dart run tool/mock_api_server.dart
```

Then ask your client to call `generate_api_client` with:

```json
{
  "baseUrl": "http://localhost:8080",
  "auth": {
    "route": "/api/auth/login",
    "credentials": { "email": "admin@acmecorp.io", "password": "secret" },
    "tokenPath": "accessToken"
  },
  "routes": [
    {
      "path": "/api/notifications",
      "responseKey": "pagination",
      "className": "Pagination"
    }
  ]
}
```

The class that comes back:

```dart
class Pagination {
  final int? page;
  final int? pageSize;
  final int? totalItems;
  final int? unreadCount;
  final int? totalPages;

  Pagination({
    this.page,
    this.pageSize,
    this.totalItems,
    this.unreadCount,
    this.totalPages,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      page: json['page'] as int?,
      pageSize: json['pageSize'] as int?,
      totalItems: json['totalItems'] as int?,
      unreadCount: json['unreadCount'] as int?,
      totalPages: json['totalPages'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'page': page,
      'pageSize': pageSize,
      'totalItems': totalItems,
      'unreadCount': unreadCount,
      'totalPages': totalPages,
    };
  }
}
```

There are more generated classes in [`mocks/`](mocks).

## How it reads JSON

- Nested objects become their own classes, and `fromJson` and `toJson` go through them.
- A list of objects becomes a typed list, and its class takes the singular name: `categories` gives `List<Category>`.
- Every field is nullable, because one response can't show which fields are always there.
- Names that clash with common Dart keywords get a `$` at the end, so `class` becomes `class$`.

## Limits

- It writes Dart only.
- You list the routes yourself. It doesn't read an OpenAPI file or find routes on its own.
- Types come from one response. For a list, they come from its first item, so a field missing there is missing from the class.
- A field that came back as `9.99` is typed `double?`, and its cast fails if the API later sends a whole number.
- `null` and empty lists become `dynamic` and `List<dynamic>`.
- Two different objects under the same key in one response share one class.

## Before you point it at a real API

The server makes real requests. `POST`, `PUT`, `PATCH` and `DELETE` routes will change data if the API lets them. The credentials you pass also go through your AI client, so use a test account.

## Tests

```sh
dart test
```
