class Notifications {
  final bool? email;
  final bool? push;
  final bool? slack;
  final String? digest;

  Notifications({
    this.email,
    this.push,
    this.slack,
    this.digest,
  });

  factory Notifications.fromJson(Map<String, dynamic> json) {
    return Notifications(
      email: json['email'] as bool?,
      push: json['push'] as bool?,
      slack: json['slack'] as bool?,
      digest: json['digest'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'push': push,
      'slack': slack,
      'digest': digest,
    };
  }
}


class Editor {
  final int? fontSize;
  final int? tabSize;
  final bool? wordWrap;
  final String? theme;

  Editor({
    this.fontSize,
    this.tabSize,
    this.wordWrap,
    this.theme,
  });

  factory Editor.fromJson(Map<String, dynamic> json) {
    return Editor(
      fontSize: json['fontSize'] as int?,
      tabSize: json['tabSize'] as int?,
      wordWrap: json['wordWrap'] as bool?,
      theme: json['theme'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fontSize': fontSize,
      'tabSize': tabSize,
      'wordWrap': wordWrap,
      'theme': theme,
    };
  }
}


class Preferences {
  final String? theme;
  final Notifications?  notifications;
  final Editor?  editor;

  Preferences({
    this.theme,
    this.notifications,
    this.editor,
  });

  factory Preferences.fromJson(Map<String, dynamic> json) {
    return Preferences(
      theme: json['theme'] as String?,
      notifications: json['notifications'] != null ? Notifications.fromJson(json['notifications'] as Map<String, dynamic>) : null,
      editor: json['editor'] != null ? Editor.fromJson(json['editor'] as Map<String, dynamic>) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'theme': theme,
      'notifications': notifications?.toJson(),
      'editor': editor?.toJson(),
    };
  }
}


class RecentActivity {
  final String? type$;
  final String? detail;
  final String? timestamp;

  RecentActivity({
    this.type$,
    this.detail,
    this.timestamp,
  });

  factory RecentActivity.fromJson(Map<String, dynamic> json) {
    return RecentActivity(
      type$: json['type'] as String?,
      detail: json['detail'] as String?,
      timestamp: json['timestamp'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type$,
      'detail': detail,
      'timestamp': timestamp,
    };
  }
}


class UserProfileResponse {
  final String? id;
  final String? email;
  final String? name;
  final String? avatar;
  final String? department;
  final String? title;
  final List<String>? permissions;
  final Preferences?  preferences;
  final bool? mfaEnabled;
  final String? lastLogin;
  final List<RecentActivity>?  recentActivity;
  final String? createdAt;

  UserProfileResponse({
    this.id,
    this.email,
    this.name,
    this.avatar,
    this.department,
    this.title,
    this.permissions,
    this.preferences,
    this.mfaEnabled,
    this.lastLogin,
    this.recentActivity,
    this.createdAt,
  });

  factory UserProfileResponse.fromJson(Map<String, dynamic> json) {
    return UserProfileResponse(
      id: json['id'] as String?,
      email: json['email'] as String?,
      name: json['name'] as String?,
      avatar: json['avatar'] as String?,
      department: json['department'] as String?,
      title: json['title'] as String?,
      permissions: (json['permissions'] as List<dynamic>?)?.map((e) => e as String).toList(),
      preferences: json['preferences'] != null ? Preferences.fromJson(json['preferences'] as Map<String, dynamic>) : null,
      mfaEnabled: json['mfaEnabled'] as bool?,
      lastLogin: json['lastLogin'] as String?,
      recentActivity: (json['recentActivity'] as List<dynamic>?)?.map((e) => RecentActivity.fromJson(e as Map<String, dynamic>)).toList(),
      createdAt: json['createdAt'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'avatar': avatar,
      'department': department,
      'title': title,
      'permissions': permissions,
      'preferences': preferences?.toJson(),
      'mfaEnabled': mfaEnabled,
      'lastLogin': lastLogin,
      'recentActivity': recentActivity,
      'createdAt': createdAt,
    };
  }
}
