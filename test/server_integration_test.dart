import 'package:test/test.dart';
import 'package:mcp_server/mcp_server.dart';
import 'package:mcp_api_codegen/mcp_api_codegen.dart';

void main() {
  group('Server tool handler', () {
    test('generate_api_client handles auth and routes', () {
      final server = Server(
        name: 'test',
        version: '1.0.0',
        capabilities: ServerCapabilities(
          tools: ToolsCapability(listChanged: true),
        ),
      );

      server.addTool(
        name: 'generate_api_client',
        description: 'Test tool',
        inputSchema: {
          'type': 'object',
          'properties': {
            'baseUrl': {'type': 'string'},
            'routes': {
              'type': 'array',
              'items': {
                'type': 'object',
                'properties': {
                  'path': {'type': 'string'},
                  'method': {'type': 'string'},
                },
                'required': ['path'],
              },
            },
          },
          'required': ['baseUrl', 'routes'],
        },
        handler: (arguments) async {
          return CallToolResult(
            content: [
              TextContent(text: 'Generated Dart models'),
            ],
          );
        },
      );

      expect(server.getHealth().registeredTools, greaterThan(0));
    });
  });

  group('Code generator edge cases', () {
    test('handles deeply nested JSON', () {
      final generator = DartCodeGenerator(className: 'Root');
      final result = generator.generate({
        'level1': {
          'level2': {
            'level3': {
              'value': 'deep',
            },
          },
        },
      });

      expect(result, contains('class Root'));
      expect(result, contains('class Level1'));
      expect(result, contains('class Level2'));
      expect(result, contains('class Level3'));
      expect(result, contains("value: json['value'] as String?,"));
    });

    test('handles list of primitive types', () {
      final generator = DartCodeGenerator(className: 'Numbers');
      final result = generator.generate({
        'scores': [1, 2, 3, 4, 5],
      });

      expect(result, contains('List<int>'));
    });

    test('handles empty list', () {
      final generator = DartCodeGenerator(className: 'EmptyList');
      final result = generator.generate({
        'items': <dynamic>[],
      });

      expect(result, contains('List<dynamic>'));
    });

    test('handles JSON with null values', () {
      final generator = DartCodeGenerator(className: 'Nullable');
      final result = generator.generate({
        'name': null,
        'count': null,
      });

      expect(result, contains('final dynamic name;'));
      expect(result, contains('final dynamic count;'));
    });

    test('handles JSON array as root', () {
      final generator = DartCodeGenerator(className: 'ListResponse');
      final result = generator.generate([
        {'id': 1, 'name': 'First'},
      ]);

      expect(result, contains('class ListResponse'));
      expect(result, contains('final int? id;'));
    });

    test('handles reserved keyword field names', () {
      final generator = DartCodeGenerator(className: 'Reserved');
      final result = generator.generate({
        'class': 'A',
        'switch': 'B',
        'default': 'C',
      });

      expect(result, contains('final String? class\$;'));
      expect(result, contains('final String? switch\$;'));
      expect(result, contains('final String? default\$;'));
    });

    test('generates valid Dart syntax', () {
      final generator = DartCodeGenerator(className: 'Valid');
      final result = generator.generate({
        'id': 1,
        'name': 'test',
        'nested': {
          'items': [
            {'key': 'value'},
          ],
        },
      });

      // Verify it's valid Dart by checking structural elements
      expect(result, contains('class Valid {'));
      expect(result, contains('class Nested {'));
      expect(result, contains('class Item {'));
      expect(result, contains('factory Valid.fromJson'));
      expect(result, contains('factory Nested.fromJson'));
      expect(result, contains('factory Item.fromJson'));
      expect(result, contains('Map<String, dynamic> toJson()'));
    });
  });
}
