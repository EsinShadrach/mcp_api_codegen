import 'dart:convert';
import 'dart:io';

const _validToken = 'Bearer mock-session-token-eyJhbGci';

void main() async {
  final server = await HttpServer.bind(InternetAddress.anyIPv4, 8080);
  print('Mock API server running on http://localhost:${server.port}');

  await for (final request in server) {
    final path = request.uri.path;
    final method = request.method;
    final auth = request.headers.value('authorization') ?? '';

    print('${request.method} $path');

    if (path == '/api/auth/login' && method == 'POST') {
      _respond(request, 200, {
        'accessToken': 'mock-session-token-eyJhbGci',
        'tokenType': 'Bearer',
        'expiresIn': 86400,
        'refreshToken': 'refresh-vXYZ789',
        'user': {
          'id': 'usr_01J',
          'email': 'admin@acmecorp.io',
          'role': 'org_admin',
        },
      });
      continue;
    }

    if (auth != _validToken) {
      _respond(request, 401, {
        'error': 'unauthorized',
        'message': 'Missing or invalid authentication token',
        'code': 'AUTH_TOKEN_INVALID',
      });
      continue;
    }

    switch ('$method $path') {
      case 'GET /api/organizations':
        _respond(request, 200, {
          'organizations': [
            {
              'id': 'org_001',
              'name': 'Acme Corp',
              'slug': 'acme-corp',
              'plan': 'enterprise',
              'billing': {
                'cycle': 'annual',
                'currency': 'USD',
                'nextInvoice': '2026-08-15',
                'monthlyQuota': {'apiCalls': 100000, 'storageGb': 500, 'seats': 50},
                'usage': {'apiCalls': 42350, 'storageGb': 187, 'seats': 42},
                'paymentMethod': {'brand': 'visa', 'last4': '4242', 'expiry': '2027-03'},
              },
              'settings': {
                'ssoEnabled': true,
                'ssoProvider': 'okta',
                'darkModeDefault': true,
                'timezone': 'America/New_York',
                'locales': ['en-US', 'es', 'fr'],
                'featureFlags': {
                  'betaAiAssistant': true,
                  'newDashboard': false,
                  'advancedAnalytics': true,
                  'webhooksV2': false,
                },
              },
              'createdAt': '2024-01-15T08:00:00Z',
              'owner': {'id': 'usr_01J', 'name': 'Jane Doe', 'email': 'jane@acmecorp.io'},
            },
          ],
          'total': 1,
          'limit': 20,
          'offset': 0,
        });

      case 'GET /api/teams':
        _respond(request, 200, {
          'teams': [
            {
              'id': 'team_eng',
              'name': 'Engineering',
              'description': 'Core platform engineering team',
              'lead': {'id': 'usr_002', 'name': 'Alice Chen', 'email': 'alice@acmecorp.io'},
              'memberCount': 12,
              'projectsCount': 4,
              'tags': ['backend', 'frontend', 'infra'],
              'metadata': {
                'channel': '#eng-team',
                'standupTime': '09:30',
                'sprintLength': 14,
                'repos': ['github.com/acme/api', 'github.com/acme/web', 'github.com/acme/mobile'],
              },
              'members': [
                {'id': 'usr_002', 'name': 'Alice Chen', 'role': 'lead', 'joinedAt': '2024-02-01'},
                {'id': 'usr_003', 'name': 'Bob Martinez', 'role': 'senior', 'joinedAt': '2024-03-15'},
                {'id': 'usr_004', 'name': 'Clara Wei', 'role': 'junior', 'joinedAt': '2025-01-10'},
                {'id': 'usr_005', 'name': 'David Kim', 'role': 'senior', 'joinedAt': '2024-06-01'},
              ],
              'createdAt': '2024-01-20T10:00:00Z',
            },
            {
              'id': 'team_ds',
              'name': 'Data Science',
              'description': 'ML and analytics team',
              'lead': {'id': 'usr_006', 'name': 'Eve Johnson', 'email': 'eve@acmecorp.io'},
              'memberCount': 6,
              'projectsCount': 3,
              'tags': ['ml', 'analytics', 'python'],
              'metadata': {
                'channel': '#data-science',
                'standupTime': '10:00',
                'sprintLength': 14,
                'repos': ['github.com/acme/ml-models', 'github.com/acme/data-pipelines'],
              },
              'members': [
                {'id': 'usr_006', 'name': 'Eve Johnson', 'role': 'lead', 'joinedAt': '2024-01-15'},
                {'id': 'usr_007', 'name': 'Frank Lee', 'role': 'senior', 'joinedAt': '2024-04-01'},
              ],
              'createdAt': '2024-01-18T14:00:00Z',
            },
          ],
        });

      case 'GET /api/projects':
        _respond(request, 200, {
          'projects': [
            {
              'id': 'proj_alpha',
              'title': 'Platform API v3',
              'description': 'Rewrite the core API gateway with rate limiting and caching',
              'status': 'in_progress',
              'priority': 'critical',
              'progress': 0.72,
              'deadline': '2026-09-01T00:00:00Z',
              'teamId': 'team_eng',
              'leadId': 'usr_002',
              'budget': {'allocated': 250000.00, 'spent': 182300.50, 'currency': 'USD'},
              'tags': ['api', 'backend', 'migration'],
              'tasks': [
                {'id': 'task_001', 'title': 'Design rate limiter', 'assignee': 'usr_003', 'status': 'done', 'estimate': 8, 'labels': ['design', 'core']},
                {'id': 'task_002', 'title': 'Implement caching layer', 'assignee': 'usr_004', 'status': 'in_progress', 'estimate': 16, 'labels': ['backend']},
                {'id': 'task_003', 'title': 'Write integration tests', 'assignee': 'usr_005', 'status': 'todo', 'estimate': 24, 'labels': ['testing']},
              ],
              'collaborators': [
                {'userId': 'usr_002', 'permission': 'owner', 'addedAt': '2025-06-01'},
                {'userId': 'usr_003', 'permission': 'write', 'addedAt': '2025-06-01'},
                {'userId': 'usr_004', 'permission': 'write', 'addedAt': '2025-06-15'},
                {'userId': 'usr_005', 'permission': 'read', 'addedAt': '2025-07-01'},
              ],
              'statusHistory': [
                {'status': 'planning', 'changedAt': '2025-06-01T09:00:00Z', 'changedBy': 'usr_002'},
                {'status': 'in_progress', 'changedAt': '2025-06-15T14:30:00Z', 'changedBy': 'usr_002'},
              ],
              'createdAt': '2025-06-01T08:00:00Z',
            },
            {
              'id': 'proj_beta',
              'title': 'Mobile App Redesign',
              'description': 'Complete UI overhaul for the mobile application',
              'status': 'planning',
              'priority': 'high',
              'progress': 0.15,
              'deadline': '2026-11-15T00:00:00Z',
              'teamId': 'team_eng',
              'leadId': 'usr_005',
              'budget': {'allocated': 180000.00, 'spent': 22300.00, 'currency': 'USD'},
              'tags': ['mobile', 'ui', 'flutter'],
              'tasks': [
                {'id': 'task_004', 'title': 'Create mockups', 'assignee': null, 'status': 'todo', 'estimate': 12, 'labels': ['design']},
              ],
              'collaborators': [
                {'userId': 'usr_005', 'permission': 'owner', 'addedAt': '2025-09-01'},
              ],
              'statusHistory': [
                {'status': 'planning', 'changedAt': '2025-09-01T10:00:00Z', 'changedBy': 'usr_005'},
              ],
              'createdAt': '2025-09-01T10:00:00Z',
            },
          ],
        });

      case 'GET /api/users/me':
        _respond(request, 200, {
          'id': 'usr_01J',
          'email': 'admin@acmecorp.io',
          'name': 'Jane Doe',
          'avatar': 'https://cdn.acme.io/avatars/jane-doe.png',
          'department': 'Engineering',
          'title': 'Staff Engineer',
          'permissions': [
            'org:read', 'org:write', 'team:read', 'team:write',
            'project:read', 'project:write', 'project:delete',
            'billing:read', 'analytics:read', 'users:read', 'users:invite',
          ],
          'preferences': {
            'theme': 'dark',
            'notifications': {
              'email': true,
              'push': false,
              'slack': true,
              'digest': 'daily',
            },
            'editor': {'fontSize': 14, 'tabSize': 2, 'wordWrap': true, 'theme': 'monokai'},
          },
          'mfaEnabled': true,
          'lastLogin': '2026-07-02T18:30:00Z',
          'recentActivity': [
            {'type': 'deploy', 'detail': 'v3.2.1 rolled out to production', 'timestamp': '2026-07-02T18:00:00Z'},
            {'type': 'comment', 'detail': 'Commented on task_002', 'timestamp': '2026-07-02T16:45:00Z'},
            {'type': 'pr_merge', 'detail': 'Merged PR #423: Fix caching bug', 'timestamp': '2026-07-02T15:30:00Z'},
            {'type': 'invite', 'detail': 'Invited Clara Wei to Engineering', 'timestamp': '2026-06-30T11:00:00Z'},
            {'type': 'settings_change', 'detail': 'Updated SSO provider to Okta', 'timestamp': '2026-06-28T09:15:00Z'},
          ],
          'createdAt': '2023-09-01T08:00:00Z',
        });

      case 'GET /api/analytics/overview':
        _respond(request, 200, {
          'period': {'start': '2026-06-01', 'end': '2026-07-01', 'granularity': 'day'},
          'metrics': {
            'activeUsers': {'current': 12843, 'previous': 11200, 'change': 0.1467},
            'apiRequests': {'current': 2450000, 'previous': 2100000, 'change': 0.1667},
            'avgResponseTime': {'current': 142.5, 'previous': 168.2, 'change': -0.1528},
            'errorRate': {'current': 0.0083, 'previous': 0.0121, 'change': -0.3140},
            'totalRevenue': {'current': 184500.00, 'previous': 162300.00, 'change': 0.1367},
          },
          'dailyBreakdown': [
            {'date': '2026-06-01', 'requests': 78500, 'errors': 42, 'avgMs': 151.2, 'users': 11200},
            {'date': '2026-06-07', 'requests': 82100, 'errors': 38, 'avgMs': 148.7, 'users': 11500},
            {'date': '2026-06-14', 'requests': 79800, 'errors': 31, 'avgMs': 143.1, 'users': 11800},
            {'date': '2026-06-21', 'requests': 85300, 'errors': 29, 'avgMs': 140.5, 'users': 12200},
            {'date': '2026-06-28', 'requests': 89100, 'errors': 25, 'avgMs': 138.3, 'users': 12843},
          ],
          'topEndpoints': [
            {'path': '/api/v3/users', 'method': 'GET', 'count': 520000, 'avgMs': 45.2, 'errorPct': 0.0012},
            {'path': '/api/v3/projects', 'method': 'GET', 'count': 380000, 'avgMs': 62.8, 'errorPct': 0.0021},
            {'path': '/api/v3/auth/login', 'method': 'POST', 'count': 290000, 'avgMs': 320.5, 'errorPct': 0.0085},
            {'path': '/api/v3/tasks', 'method': 'POST', 'count': 195000, 'avgMs': 88.3, 'errorPct': 0.0018},
          ],
        });

      case 'GET /api/workflows':
        _respond(request, 200, {
          'workflows': [
            {
              'id': 'wf_deploy',
              'name': 'Production Deployment',
              'enabled': true,
              'trigger': {
                'type': 'webhook',
                'source': 'github',
                'events': ['push:main', 'release:published'],
                'conditions': {
                  'requiredApprovals': 2,
                  'requireCiPass': true,
                  'branch': 'main',
                },
              },
              'steps': [
                {'order': 1, 'name': 'Run Tests', 'action': 'ci_test', 'timeout': 600, 'retries': 1, 'onFailure': 'stop'},
                {'order': 2, 'name': 'Build Artifacts', 'action': 'docker_build', 'timeout': 900, 'retries': 0, 'onFailure': 'stop'},
                {'order': 3, 'name': 'Deploy Staging', 'action': 'k8s_deploy', 'params': {'namespace': 'staging', 'replicas': 2}, 'timeout': 300, 'retries': 2, 'onFailure': 'stop'},
                {'order': 4, 'name': 'Smoke Tests', 'action': 'smoke_test', 'params': {'url': 'https://staging.acme.io/health'}, 'timeout': 120, 'retries': 0, 'onFailure': 'rollback'},
                {'order': 5, 'name': 'Approve Production', 'action': 'manual_approval', 'params': {'requiredApprovers': ['usr_002', 'usr_006']}, 'timeout': 3600, 'retries': 0, 'onFailure': 'stop'},
                {'order': 6, 'name': 'Deploy Production', 'action': 'k8s_deploy', 'params': {'namespace': 'production', 'replicas': 10, 'strategy': 'rolling'}, 'timeout': 600, 'retries': 1, 'onFailure': 'rollback'},
              ],
              'lastRun': {
                'status': 'success',
                'startedAt': '2026-07-02T17:00:00Z',
                'completedAt': '2026-07-02T17:08:32Z',
                'commitSha': 'a1b2c3d4e5f6',
                'triggeredBy': 'usr_002',
              },
              'stats': {
                'totalRuns': 847,
                'successRate': 0.987,
                'avgDuration': 482.3,
                'lastWeekRuns': 23,
              },
              'createdAt': '2024-03-01T10:00:00Z',
              'updatedAt': '2026-06-28T14:00:00Z',
            },
            {
              'id': 'wf_backup',
              'name': 'Daily Database Backup',
              'enabled': true,
              'trigger': {
                'type': 'schedule',
                'source': 'cron',
                'events': [],
                'conditions': {'cron': '0 2 * * *', 'timezone': 'UTC'},
              },
              'steps': [
                {'order': 1, 'name': 'Snapshot DB', 'action': 'db_snapshot', 'timeout': 1800, 'retries': 1, 'onFailure': 'stop'},
                {'order': 2, 'name': 'Upload to S3', 'action': 's3_upload', 'timeout': 600, 'retries': 2, 'onFailure': 'warn'},
                {'order': 3, 'name': 'Verify Checksum', 'action': 'checksum_verify', 'timeout': 60, 'retries': 0, 'onFailure': 'warn'},
                {'order': 4, 'name': 'Cleanup Old Backups', 'action': 's3_cleanup', 'params': {'retentionDays': 30}, 'timeout': 120, 'retries': 0, 'onFailure': 'warn'},
              ],
              'lastRun': {
                'status': 'success',
                'startedAt': '2026-07-02T02:00:00Z',
                'completedAt': '2026-07-02T02:25:18Z',
                'triggeredBy': 'system',
              },
              'stats': {
                'totalRuns': 487,
                'successRate': 0.998,
                'avgDuration': 1518.0,
                'lastWeekRuns': 7,
              },
              'createdAt': '2024-01-10T00:00:00Z',
              'updatedAt': '2026-05-15T12:00:00Z',
            },
          ],
        });

      case 'GET /api/notifications':
        _respond(request, 200, {
          'notifications': [
            {
              'id': 'notif_001',
              'type': 'deploy_complete',
              'title': 'Production deployment succeeded',
              'body': 'Version v3.2.1 was deployed to production successfully.',
              'severity': 'info',
              'read': false,
              'actions': [
                {'label': 'View Details', 'url': '/deployments/424', 'method': 'GET'},
                {'label': 'Rollback', 'url': '/deployments/424/rollback', 'method': 'POST', 'dangerous': true},
              ],
              'source': {'type': 'workflow', 'id': 'wf_deploy', 'name': 'Production Deployment'},
              'createdAt': '2026-07-02T17:08:32Z',
            },
            {
              'id': 'notif_002',
              'type': 'budget_alert',
              'title': 'Engineering budget at 73%',
              'body': 'The Engineering department has used \$182,300 of \$250,000 allocated budget.',
              'severity': 'warning',
              'read': false,
              'actions': [
                {'label': 'View Budget', 'url': '/org/budget', 'method': 'GET'},
              ],
              'source': {'type': 'system', 'id': 'budget_tracker'},
              'createdAt': '2026-07-01T09:00:00Z',
            },
            {
              'id': 'notif_003',
              'type': 'mention',
              'title': 'Alice Chen mentioned you',
              'body': '@jane can you review the rate limiter design when you get a chance?',
              'severity': 'info',
              'read': true,
              'actions': [
                {'label': 'View Task', 'url': '/tasks/task_001', 'method': 'GET'},
              ],
              'source': {'type': 'task', 'id': 'task_001', 'name': 'Design rate limiter'},
              'createdAt': '2026-06-30T14:22:00Z',
            },
            {
              'id': 'notif_004',
              'type': 'error_alert',
              'title': 'Error rate spike detected',
              'body': 'Error rate on /api/v3/users increased to 2.3% in the last 5 minutes.',
              'severity': 'critical',
              'read': false,
              'actions': [
                {'label': 'View Dashboard', 'url': '/analytics/errors', 'method': 'GET'},
                {'label': 'View Logs', 'url': '/logs?service=api&severity=error', 'method': 'GET'},
              ],
              'source': {'type': 'monitor', 'id': 'monitor_error_rate'},
              'createdAt': '2026-06-29T22:15:00Z',
            },
          ],
          'pagination': {
            'page': 1,
            'pageSize': 20,
            'totalItems': 4,
            'unreadCount': 3,
            'totalPages': 1,
          },
          'filters': {
            'types': ['deploy_complete', 'budget_alert', 'mention', 'error_alert', 'invite'],
            'severities': ['info', 'warning', 'critical'],
          },
        });

      default:
        _respond(request, 404, {'error': 'not_found', 'path': path});
    }
  }
}

void _respond(HttpRequest request, int status, Map<String, dynamic> body) {
  request.response.statusCode = status;
  request.response.headers.contentType = ContentType.json;
  request.response.write(jsonEncode(body));
  request.response.close();
}
