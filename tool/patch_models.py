import re, os, sys

mocks_dir = os.path.join(os.path.dirname(__file__), '..', 'mocks')

# All non-nullable Dart types that need `?` appended
_PRIMITIVE_TYPES = {'int', 'double', 'String', 'bool'}

def fix_file(filepath):
    with open(filepath, 'r') as f:
        content = f.read()

    # 1. Replace `String.fromJson(e as Map<String, dynamic>)` with `e as String`
    content = re.sub(
        r'String\.fromJson\(e as Map<String, dynamic>\)',
        'e as String',
        content
    )

    # 2. Fix toJson for primitive lists: `field?.map((e) => e.toJson()).toList()` -> `field`
    # Match patterns like `tags?.map((e) => e.toJson()).toList()` on its own line
    content = re.sub(
        r"(\s+)(\w+)\?\.map\(\(e\) => e\.toJson\(\)\)\.toList\(\),",
        lambda m: f"{m.group(1)}{m.group(2)},",
        content
    )

    IDENT = r'[\w$]+'

    # 3. Replace `final PrimitiveType fieldName;` with `final PrimitiveType? fieldName;`
    # Match lines like: `  final int apiCalls;` or `  final String type$;`
    def make_nullable(m):
        indent = m.group(1)
        typ = m.group(2)
        field = m.group(3)
        return f'{indent}final {typ}? {field};'

    content = re.sub(
        rf'^(\s+)final (int|double|String|bool) ({IDENT});$',
        make_nullable,
        content,
        flags=re.MULTILINE
    )

    # 4. Replace `final List<PrimitiveType> fieldName;` with `final List<PrimitiveType>? fieldName;`
    content = re.sub(
        rf'^(\s+)final (List<(?:int|double|String|bool|dynamic)>)(\s+{IDENT});$',
        lambda m: f'{m.group(1)}final {m.group(2)}?{m.group(3)};',
        content,
        flags=re.MULTILINE
    )

    # 5. Replace `final SomeObject fieldName;` (object types) with `final SomeObject? fieldName;`
    # Match lines like: `  final Organization organization;` or `  final List<Organization> organizations;`
    # But NOT `final int`, `final String`, `final bool`, `final double`, `final dynamic`
    def make_obj_nullable(m):
        indent = m.group(1)
        typ = m.group(2)
        field = m.group(3)
        # Skip if already nullable or dynamic
        if typ.endswith('?') or typ == 'dynamic':
            return m.group(0)
        return f'{indent}final {typ}? {field};'

    content = re.sub(
        rf'^(\s+)final (List<[A-Z]\w+>|[A-Z]\w+)(\s+{IDENT});$',
        make_obj_nullable,
        content,
        flags=re.MULTILINE
    )

    # 6. Replace `required this.fieldName,` with `this.fieldName,`
    content = re.sub(r'required this\.', 'this.', content)

    with open(filepath, 'w') as f:
        f.write(content)

    print(f'  patched {os.path.basename(filepath)}')

for fname in sorted(os.listdir(mocks_dir)):
    if fname.endswith('.dart'):
        fix_file(os.path.join(mocks_dir, fname))
