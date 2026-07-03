class DartCodeGenerator {
  final String? className;
  final Set<String> _generatedClasses = {};
  final List<String> _classDefinitions = [];

  DartCodeGenerator({this.className});

  String generate(dynamic json) {
    _generatedClasses.clear();
    _classDefinitions.clear();

    final inferredName = className ?? _inferTypeName('');
    final parsedJson = _normalizeJson(json);

    _buildClass(inferredName, parsedJson);

    return _classDefinitions.join('\n\n');
  }

  Map<String, dynamic> _normalizeJson(dynamic json) {
    if (json is List) {
      if (json.isNotEmpty && json.first is Map) {
        return Map<String, dynamic>.from(json.first as Map);
      }
      return <String, dynamic>{};
    }
    if (json is Map) {
      return Map<String, dynamic>.from(json);
    }
    return <String, dynamic>{};
  }

  String _inferTypeName(String key) {
    if (key.isEmpty) return 'ApiResponse';
    return _pascalCase(key);
  }

  String _pascalCase(String input) {
    if (input.isEmpty) return input;
    final parts = input.split(RegExp(r'[_\-\s/]'));
    final result = parts.map((p) {
      if (p.isEmpty) return '';
      return p[0].toUpperCase() + p.substring(1);
    }).join();
    
    if (result.isEmpty) return 'ApiResponse';
    if (RegExp(r'^[0-9]').hasMatch(result)) return 'A_$result';
    return result;
  }

  String _camelCase(String input) {
    if (input.isEmpty) return input;
    final pascal = _pascalCase(input);
    return pascal[0].toLowerCase() + pascal.substring(1);
  }

  String _escapeFieldName(String name) {
    if (name == 'class' || name == 'switch' || name == 'default' || 
        name == 'import' || name == 'export' || name == 'enum' ||
        name == 'type' || name == 'static' || name == 'new' ||
        name == 'var' || name == 'final' || name == 'const') {
      return '$name\$';
    }
    return name;
  }

  void _buildClass(String className, Map<String, dynamic> json) {
    if (_generatedClasses.contains(className)) return;
    _generatedClasses.add(className);

    if (json.isEmpty) {
      _classDefinitions.add('''
class $className {
  $className();

  factory $className.fromJson(Map<String, dynamic> json) {
    return $className();
  }

  Map<String, dynamic> toJson() => {};
}
''');
      return;
    }

    final fields = <_FieldInfo>[];
    final childClasses = <String, Map<String, dynamic>>{};

    for (final entry in json.entries) {
      final key = entry.key;
      final value = entry.value;
      final fieldInfo = _analyzeField(key, value, childClasses);
      fields.add(fieldInfo);
    }

    for (final childEntry in childClasses.entries) {
      _buildClass(childEntry.key, childEntry.value);
    }

    final buffer = StringBuffer();
    buffer.writeln('class $className {');

    for (final field in fields) {
      final type = '${field.type}${field.isNullable ? '' : '?'}';
      buffer.writeln('  final $type ${_escapeFieldName(field.name)};');
    }

    buffer.writeln();
    buffer.writeln('  $className({');
    for (final field in fields) {
      buffer.writeln('    this.${_escapeFieldName(field.name)},');
    }
    buffer.writeln('  });');
    buffer.writeln();

    _writeFromJson(buffer, className, fields);
    buffer.writeln();
    _writeToJson(buffer, fields);

    buffer.writeln('}');
    _classDefinitions.add(buffer.toString());
  }

  _FieldInfo _analyzeField(
    String key,
    dynamic value,
    Map<String, Map<String, dynamic>> childClasses,
  ) {
    final fieldName = _camelCase(key);
    final typeName = _inferTypeName(key);

    if (value == null) {
      return _FieldInfo(
        name: fieldName,
        type: 'dynamic',
        jsonKey: key,
        isNullable: true,
        isList: false,
      );
    }

    if (value is Map) {
      childClasses[typeName] = Map<String, dynamic>.from(value);
      return _FieldInfo(
        name: fieldName,
        type: typeName,
        jsonKey: key,
        isNullable: false,
        isList: false,
      );
    }

    if (value is List) {
      return _analyzeListField(key, fieldName, typeName, value, childClasses);
    }

    final dartType = _jsonTypeToDart(value);
    return _FieldInfo(
      name: fieldName,
      type: dartType,
      jsonKey: key,
      isNullable: false,
      isList: false,
    );
  }

  _FieldInfo _analyzeListField(
    String key,
    String fieldName,
    String typeName,
    List<dynamic> list,
    Map<String, Map<String, dynamic>> childClasses,
  ) {
    if (list.isEmpty) {
      return _FieldInfo(
        name: fieldName,
        type: 'List<dynamic>',
        jsonKey: key,
        isNullable: false,
        isList: true,
      );
    }

    final firstElement = list.first;

    if (firstElement is Map) {
      final elementTypeName = _singularize(typeName);
      childClasses[elementTypeName] = Map<String, dynamic>.from(firstElement);
      return _FieldInfo(
        name: fieldName,
        type: 'List<$elementTypeName>',
        jsonKey: key,
        isNullable: false,
        isList: true,
        isObjectList: true,
      );
    }

    final elementType = _jsonTypeToDart(firstElement);
    final hasNulls = list.any((e) => e == null);
    final elementTypeStr = hasNulls ? 'dynamic' : elementType;

    return _FieldInfo(
      name: fieldName,
      type: 'List<$elementTypeStr>',
      jsonKey: key,
      isNullable: false,
      isList: true,
    );
  }

  String _jsonTypeToDart(dynamic value) {
    if (value == null) return 'dynamic';
    if (value is int) return 'int';
    if (value is double) return 'double';
    if (value is bool) return 'bool';
    if (value is String) return 'String';
    if (value is List) return 'List<dynamic>';
    if (value is Map) return 'Map<String, dynamic>';
    return 'dynamic';
  }

  String _singularize(String word) {
    if (word.endsWith('ies')) {
      return '${word.substring(0, word.length - 3)}y';
    }
    if (word.endsWith('s')) {
      return word.substring(0, word.length - 1);
    }
    if (word.endsWith('List') || word == 'List') {
      return '${word}Item';
    }
    return word;
  }

  void _writeFromJson(
    StringBuffer buffer,
    String className,
    List<_FieldInfo> fields,
  ) {
    buffer.writeln("  factory $className.fromJson(Map<String, dynamic> json) {");
    buffer.writeln('    return $className(');

    for (final field in fields) {
      final jsonAccess = "json['${field.jsonKey}']";
      final escapedName = _escapeFieldName(field.name);

      if (field.isList && field.isObjectList) {
        final innerType = field.type.substring(5, field.type.length - 1);
        buffer.writeln(
          "      $escapedName: ($jsonAccess as List<dynamic>?)"
          '?.map((e) => $innerType.fromJson(e as Map<String, dynamic>))'
          '.toList(),',
        );
      } else if (field.isList && field.type != 'List<dynamic>') {
        final innerType = field.type.substring(5, field.type.length - 1);
        buffer.writeln(
          "      $escapedName: ($jsonAccess as List<dynamic>?)"
          '?.map((e) => e as $innerType)'
          '.toList(),',
        );
      } else if (field.type.contains('.') && !field.type.startsWith('List<')) {
        buffer.writeln(
          "      $escapedName: $jsonAccess != null"
          ' ? ${field.type}.fromJson($jsonAccess as Map<String, dynamic>)'
          ' : null,',
        );
      } else {
        buffer.writeln(
          "      $escapedName: $jsonAccess as ${field.isNullable ? 'dynamic' : field.type}?,"
        );
      }
    }

    buffer.writeln('    );');
    buffer.writeln('  }');
  }

  void _writeToJson(
    StringBuffer buffer,
    List<_FieldInfo> fields,
  ) {
    buffer.writeln('  Map<String, dynamic> toJson() {');
    buffer.writeln('    return {');

    for (final field in fields) {
      final escapedName = _escapeFieldName(field.name);

      if (field.isList && field.isObjectList) {
        buffer.writeln(
          "      '${field.jsonKey}': $escapedName?.map((e) => e.toJson()).toList(),",
        );
      } else if (field.isList && field.type != 'List<dynamic>') {
        buffer.writeln(
          "      '${field.jsonKey}': $escapedName,",
        );
      } else if (field.type.contains('.') && !field.type.startsWith('List<')) {
        buffer.writeln(
          "      '${field.jsonKey}': $escapedName?.toJson(),",
        );
      } else {
        buffer.writeln(
          "      '${field.jsonKey}': $escapedName,",
        );
      }
    }

    buffer.writeln('    };');
    buffer.writeln('  }');
  }
}

class _FieldInfo {
  final String name;
  final String type;
  final String jsonKey;
  final bool isNullable;
  final bool isList;
  final bool isObjectList;

  const _FieldInfo({
    required this.name,
    required this.type,
    required this.jsonKey,
    required this.isNullable,
    required this.isList,
    this.isObjectList = false,
  });
}


