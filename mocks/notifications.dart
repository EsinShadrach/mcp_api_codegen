class Action {
  final String? label;
  final String? url;
  final String? method;

  Action({
    this.label,
    this.url,
    this.method,
  });

  factory Action.fromJson(Map<String, dynamic> json) {
    return Action(
      label: json['label'] as String?,
      url: json['url'] as String?,
      method: json['method'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'label': label,
      'url': url,
      'method': method,
    };
  }
}


class Source {
  final String? type$;
  final String? id;
  final String? name;

  Source({
    this.type$,
    this.id,
    this.name,
  });

  factory Source.fromJson(Map<String, dynamic> json) {
    return Source(
      type$: json['type'] as String?,
      id: json['id'] as String?,
      name: json['name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type$,
      'id': id,
      'name': name,
    };
  }
}


class Notification {
  final String? id;
  final String? type$;
  final String? title;
  final String? body;
  final String? severity;
  final bool? read;
  final List<Action>?  actions;
  final Source?  source;
  final String? createdAt;

  Notification({
    this.id,
    this.type$,
    this.title,
    this.body,
    this.severity,
    this.read,
    this.actions,
    this.source,
    this.createdAt,
  });

  factory Notification.fromJson(Map<String, dynamic> json) {
    return Notification(
      id: json['id'] as String?,
      type$: json['type'] as String?,
      title: json['title'] as String?,
      body: json['body'] as String?,
      severity: json['severity'] as String?,
      read: json['read'] as bool?,
      actions: (json['actions'] as List<dynamic>?)?.map((e) => Action.fromJson(e as Map<String, dynamic>)).toList(),
      source: json['source'] != null ? Source.fromJson(json['source'] as Map<String, dynamic>) : null,
      createdAt: json['createdAt'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type$,
      'title': title,
      'body': body,
      'severity': severity,
      'read': read,
      'actions': actions,
      'source': source?.toJson(),
      'createdAt': createdAt,
    };
  }
}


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


class Filters {
  final List<String>? types;
  final List<String>? severities;

  Filters({
    this.types,
    this.severities,
  });

  factory Filters.fromJson(Map<String, dynamic> json) {
    return Filters(
      types: (json['types'] as List<dynamic>?)?.map((e) => e as String).toList(),
      severities: (json['severities'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'types': types,
      'severities': severities,
    };
  }
}


class NotificationsResponse {
  final List<Notification>?  notifications;
  final Pagination?  pagination;
  final Filters?  filters;

  NotificationsResponse({
    this.notifications,
    this.pagination,
    this.filters,
  });

  factory NotificationsResponse.fromJson(Map<String, dynamic> json) {
    return NotificationsResponse(
      notifications: (json['notifications'] as List<dynamic>?)?.map((e) => Notification.fromJson(e as Map<String, dynamic>)).toList(),
      pagination: json['pagination'] != null ? Pagination.fromJson(json['pagination'] as Map<String, dynamic>) : null,
      filters: json['filters'] != null ? Filters.fromJson(json['filters'] as Map<String, dynamic>) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'notifications': notifications,
      'pagination': pagination?.toJson(),
      'filters': filters?.toJson(),
    };
  }
}
