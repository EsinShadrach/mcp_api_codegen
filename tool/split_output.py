import sys, re, os

content = sys.stdin.read()

sections = re.split(r'\n// === (/api/[^ ]+) ===\n', content)
# sections[0] is the header, then alternating: path, body, path, body...

mocks_dir = os.path.join(os.path.dirname(__file__), '..', 'mocks')
os.makedirs(mocks_dir, exist_ok=True)

route_to_file = {
    '/api/organizations': 'organizations.dart',
    '/api/teams': 'teams.dart',
    '/api/projects': 'projects.dart',
    '/api/users/me': 'user_profile.dart',
    '/api/analytics/overview': 'analytics.dart',
    '/api/workflows': 'workflows.dart',
    '/api/notifications': 'notifications.dart',
}

for i in range(1, len(sections), 2):
    path = sections[i]
    body = sections[i + 1].strip()
    fname = route_to_file.get(path)
    if fname:
        filepath = os.path.join(mocks_dir, fname)
        with open(filepath, 'w') as f:
            f.write(body + '\n')
        print(f'{fname} ({path})')
    else:
        print(f'unknown path: {path}')
