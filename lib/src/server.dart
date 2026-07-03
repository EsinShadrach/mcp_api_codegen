import 'dart:io';
import 'package:mcp_server/mcp_server.dart';
import 'api_client.dart';
import 'code_generator.dart';

void runMcpServer() {
  final server = Server(
    name: 'mcp-api-codegen',
    version: '1.0.0',
    capabilities: ServerCapabilities(
      tools: ToolsCapability(listChanged: true),
    ),
  );

  server.addTool(
    name: 'generate_api_client',
    description: 'Generate Dart data classes from API routes. '
        'Supply a base URL, authentication routes to obtain a session token, '
        'and a list of API routes to call. The server will authenticate, '
        'call each route with the token, parse JSON responses, and generate '
        'Dart data class definitions.',
    inputSchema: {
      'type': 'object',
      'properties': {
        'baseUrl': {
          'type': 'string',
          'description': 'Base URL for the API (e.g. https://api.example.com)',
        },
        'auth': {
          'type': 'object',
          'description': 'Authentication configuration',
          'properties': {
            'route': {
              'type': 'string',
              'description': 'The auth route path (e.g. /api/auth/login)',
            },
            'method': {
              'type': 'string',
              'description': 'HTTP method for auth (GET, POST, etc.)',
              'default': 'POST',
            },
            'credentials': {
              'type': 'object',
              'description': 'Credentials to send to the auth route',
              'additionalProperties': true,
            },
            'tokenPath': {
              'type': 'string',
              'description': 'Dot-separated path to extract token from response '
                  '(e.g. "data.token" or "accessToken")',
            },
            'headers': {
              'type': 'object',
              'description': 'Additional headers for the auth request',
              'additionalProperties': {'type': 'string'},
            },
          },
          'required': ['route', 'tokenPath'],
        },
        'routes': {
          'type': 'array',
          'description': 'List of API routes to call and generate classes for',
          'items': {
            'type': 'object',
            'properties': {
              'path': {
                'type': 'string',
                'description': 'Route path (e.g. /api/users)',
              },
              'method': {
                'type': 'string',
                'description': 'HTTP method (GET, POST, PUT, DELETE, PATCH)',
                'default': 'GET',
              },
              'className': {
                'type': 'string',
                'description': 'Optional custom class name for the generated model',
              },
              'headers': {
                'type': 'object',
                'description': 'Additional headers for this route',
                'additionalProperties': {'type': 'string'},
              },
              'body': {
                'type': 'object',
                'description': 'Request body for POST/PUT/PATCH requests',
                'additionalProperties': true,
              },
              'responseKey': {
                'type': 'string',
                'description': 'Dot-separated path to extract response data '
                    '(e.g. "data.users" to use inner data instead of full response)',
              },
            },
            'required': ['path'],
          },
        },
      },
      'required': ['baseUrl', 'routes'],
    },
    handler: (arguments) async {
      final baseUrl = arguments['baseUrl'] as String;
      final authConfig = arguments['auth'] as Map<String, dynamic>?;
      final routes = arguments['routes'] as List<dynamic>;

      final apiClient = ApiClient(baseUrl);

      if (authConfig != null) {
        stderr.writeln('Authenticating via ${authConfig['route']}...');
        final token = await _authenticate(apiClient, authConfig);
        if (token == null) {
          return CallToolResult(
            content: [TextContent(text: 'Authentication failed: no token returned')],
            isError: true,
          );
        }
        apiClient.setToken(token);
        stderr.writeln('Authentication successful, token obtained.');
      }

      final Map<String, String> generatedClasses = {};

      for (int i = 0; i < routes.length; i++) {
        final route = routes[i] as Map<String, dynamic>;
        final path = route['path'] as String;
        final method = (route['method'] as String?) ?? 'GET';
        final className = route['className'] as String?;
        final headers = route['headers'] as Map<String, dynamic>?;
        final body = route['body'] as Map<String, dynamic>?;
        final responseKey = route['responseKey'] as String?;

        stderr.writeln('[$i/${routes.length}] Calling $method $path...');

        try {
          final responseData = await apiClient.callRoute(
            path: path,
            method: method,
            headers: headers,
            body: body,
            responseKey: responseKey,
          );

          final generator = DartCodeGenerator(
            className: className ?? _inferClassNameFromPath(path),
          );
          final dartClass = generator.generate(responseData);
          generatedClasses[path] = dartClass;
          stderr.writeln('  -> Generated class for $path');
        } catch (e) {
          stderr.writeln('  -> Error on $path: $e');
          generatedClasses[path] = '// Error calling $method $path: $e\n';
        }
      }

      final buffer = StringBuffer();
      buffer.writeln('// Generated Dart models');
      buffer.writeln('// Base URL: $baseUrl');
      if (authConfig != null) {
        buffer.writeln('// Auth: ${authConfig['route']}');
      }
      buffer.writeln();

      for (final entry in generatedClasses.entries) {
        buffer.writeln('// === ${entry.key} ===');
        buffer.writeln(entry.value);
        buffer.writeln();
      }

      return CallToolResult(
        content: [TextContent(text: buffer.toString())],
      );
    },
  );

  final transport = StdioServerTransport();
  server.connect(transport);

  stderr.writeln('MCP API Codegen server running on stdio');
}

Future<String?> _authenticate(ApiClient client, Map<String, dynamic> auth) async {
  final route = auth['route'] as String;
  final method = (auth['method'] as String?) ?? 'POST';
  final credentials = auth['credentials'] as Map<String, dynamic>?;
  final tokenPath = auth['tokenPath'] as String;
  final headers = auth['headers'] as Map<String, dynamic>?;

  try {
    final response = await client.callRoute(
      path: route,
      method: method,
      headers: headers,
      body: credentials,
    );

    if (response is Map) {
      final token = _extractByKey(response, tokenPath);
      if (token is String && token.isNotEmpty) {
        return token;
      }
    }
    return null;
  } catch (e) {
    stderr.writeln('Auth request failed: $e');
    rethrow;
  }
}

String _inferClassNameFromPath(String path) {
  final segments = path
      .split('/')
      .where((s) => s.isNotEmpty && !s.startsWith('{') && !s.startsWith(':'))
      .map(_pascalCase)
      .join('');

  if (segments.isEmpty) return 'ApiResponse';
  return segments;
}

String _pascalCase(String input) {
  if (input.isEmpty) return input;
  final parts = input.split(RegExp(r'[_\-\s]'));
  return parts.map((p) {
    if (p.isEmpty) return '';
    return p[0].toUpperCase() + p.substring(1);
  }).join();
}

dynamic _extractByKey(dynamic data, String keyPath) {
  var current = data;
  final keys = keyPath.split('.');
  for (final key in keys) {
    if (current is Map && current.containsKey(key)) {
      current = current[key];
    } else {
      throw ArgumentError('Key path "$keyPath" not found in response');
    }
  }
  return current;
}
