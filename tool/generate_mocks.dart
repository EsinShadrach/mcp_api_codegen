import 'dart:convert';
import 'dart:io';
import 'package:mcp_api_codegen/mcp_api_codegen.dart';

Future<void> main() async {
  final client = HttpClient();
  final baseUrl = 'http://localhost:8080';

  // Authenticate (unprotected route)
  stdout.writeln('Authenticating...');
  final authReq = await client.postUrl(Uri.parse('$baseUrl/api/auth/login'));
  authReq.headers.contentType = ContentType.json;
  authReq.write(jsonEncode({'email': 'admin@acmecorp.io', 'password': 'secret'}));
  final authResp = await authReq.close();
  final authBody = await authResp.transform(utf8.decoder).join();
  final authData = jsonDecode(authBody) as Map<String, dynamic>;
  final token = authData['accessToken'] as String;
  stdout.writeln('Token obtained: $token');

  final routes = [
    ('/api/organizations', 'OrganizationsResponse'),
    ('/api/teams', 'TeamsResponse'),
    ('/api/projects', 'ProjectsResponse'),
    ('/api/users/me', 'UserProfileResponse'),
    ('/api/analytics/overview', 'AnalyticsResponse'),
    ('/api/workflows', 'WorkflowsResponse'),
    ('/api/notifications', 'NotificationsResponse'),
  ];

  final buffer = StringBuffer();
  buffer.writeln('// Generated Dart models');
  buffer.writeln('// Base URL: $baseUrl');
  buffer.writeln('// Auth: /api/auth/login (Bearer token)');
  buffer.writeln();

  for (final entry in routes) {
    final path = entry.$1;
    final className = entry.$2;

    stdout.writeln('Calling GET $path...');
    final req = await client.getUrl(Uri.parse('$baseUrl$path'));
    req.headers.set('Authorization', 'Bearer $token');
    req.headers.contentType = ContentType.json;
    final resp = await req.close();

    if (resp.statusCode != 200) {
      final body = await resp.transform(utf8.decoder).join();
      stderr.writeln('  ERROR $path: ${resp.statusCode} $body');
      buffer.writeln('// === $path (ERROR) ===');
      buffer.writeln('// Error: HTTP ${resp.statusCode}');
      buffer.writeln();
      continue;
    }

    final body = await resp.transform(utf8.decoder).join();
    final data = jsonDecode(body);

    final generator = DartCodeGenerator(className: className);
    final dartClass = generator.generate(data);

    buffer.writeln('// === $path ===');
    buffer.writeln(dartClass);
    buffer.writeln();
  }

  client.close();

  final outDir = Directory('mocks');
  if (!await outDir.exists()) await outDir.create();

  final outFile = File('${outDir.path}/generated_models.dart');
  await outFile.writeAsString(buffer.toString());
  stdout.writeln('\nWritten to ${outFile.path}');
}
