import 'package:test/test.dart';
import 'package:mcp_api_codegen/mcp_api_codegen.dart';

void main() {
  group('DartCodeGenerator', () {
    test('generates class from simple flat JSON', () {
      final generator = DartCodeGenerator(className: 'User');
      final result = generator.generate({
        'id': 1,
        'name': 'Alice',
        'email': 'alice@example.com',
        'isActive': true,
      });

      expect(result, contains('class User {'));
      expect(result, contains('final int? id;'));
      expect(result, contains('final String? name;'));
      expect(result, contains('final String? email;'));
      expect(result, contains('final bool? isActive;'));
      expect(result, contains('User.fromJson'));
      expect(result, contains('toJson()'));
    });

    test('generates class with nested object', () {
      final generator = DartCodeGenerator(className: 'ApiResponse');
      final result = generator.generate({
        'status': 'ok',
        'data': {
          'id': 1,
          'title': 'Hello',
        },
      });

      expect(result, contains('class ApiResponse'));
      expect(result, contains('class Data'));
      expect(result, contains('final Data? data;'));
    });

    test('reads and writes a nested object through its own class', () {
      final generator = DartCodeGenerator(className: 'Team');
      final result = generator.generate({
        'name': 'Engineering',
        'lead': {'id': 'usr_002', 'name': 'Alice'},
      });

      expect(
        result,
        contains(
          "lead: json['lead'] != null"
          " ? Lead.fromJson(json['lead'] as Map<String, dynamic>)"
          ' : null,',
        ),
      );
      expect(result, contains("'lead': lead?.toJson(),"));
      expect(result, isNot(contains("json['lead'] as Lead?")));
    });

    test('generates class with list of objects', () {
      final generator = DartCodeGenerator(className: 'UsersResponse');
      final result = generator.generate({
        'users': [
          {'id': 1, 'name': 'Alice'},
          {'id': 2, 'name': 'Bob'},
        ],
      });

      expect(result, contains('class UsersResponse'));
      expect(result, contains('class User'));
      expect(result, contains('final List<User>? users;'));
      expect(result, contains('.map((e) => User.fromJson(e as Map<String, dynamic>))'));
    });

    test('handles primitive lists', () {
      final generator = DartCodeGenerator(className: 'TagsResponse');
      final result = generator.generate({
        'tags': ['dart', 'flutter', 'mcp'],
      });

      expect(result, contains('class TagsResponse'));
      expect(result, contains('final List<String>? tags;'));
    });

    test('handles empty object', () {
      final generator = DartCodeGenerator(className: 'Empty');
      final result = generator.generate({});

      expect(result, contains('class Empty'));
      expect(result, contains('fromJson'));
      expect(result, contains('toJson() => {};'));
    });

    test('handles mixed types', () {
      final generator = DartCodeGenerator(className: 'Mixed');
      final result = generator.generate({
        'count': 42,
        'price': 19.99,
        'description': null,
      });

      expect(result, contains('final int? count;'));
      expect(result, contains('final double? price;'));
      expect(result, contains('final dynamic description;'));
    });

    test('class name inferred from path', () {
      final path = '/api/v2/users/profile';
      expect(_inferClassNameForTest(path), 'ApiV2UsersProfile');
    });

    test('handles numeric fields gracefully', () {
      final generator = DartCodeGenerator(className: 'Response');
      final result = generator.generate({
        '404': 'Not Found',
        '200': 'OK',
      });

      // The class should still compile
      expect(result, contains('class Response'));
      // The leading digits should be handled
      expect(result, contains('a_200'));
    });

    test('singularizes list type names', () {
      final generator = DartCodeGenerator(className: 'CategoriesResponse');
      final result = generator.generate({
        'categories': [
          {'id': 1, 'name': 'Dart'},
        ],
      });

      expect(result, contains('class Category'));
      expect(result, contains('final List<Category>? categories;'));
    });

    test('generates fromJson factory with correct typing', () {
      final generator = DartCodeGenerator(className: 'Product');
      final result = generator.generate({
        'id': 1,
        'title': 'Widget',
        'price': 9.99,
        'inStock': true,
      });

      expect(result, contains("id: json['id'] as int?,"));
      expect(result, contains("title: json['title'] as String?,"));
      expect(result, contains("price: json['price'] as double?,"));
      expect(result, contains("inStock: json['inStock'] as bool?,"));
      expect(result, contains('final int? id;'));
      expect(result, contains('final String? title;'));
      expect(result, contains('final double? price;'));
      expect(result, contains('final bool? inStock;'));
    });
  });
}

/// Helper function to test class name inference
String _inferClassNameForTest(String path) {
  final segments = path
      .split('/')
      .where((s) => s.isNotEmpty && !s.startsWith('{') && !s.startsWith(':'));

  if (segments.isEmpty) return 'ApiResponse';

  return segments.map((p) {
    if (p.isEmpty) return '';
    return p[0].toUpperCase() + p.substring(1);
  }).join();
}
