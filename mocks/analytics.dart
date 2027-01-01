class Period {
  final String? start;
  final String? end;
  final String? granularity;

  Period({
    this.start,
    this.end,
    this.granularity,
  });

  factory Period.fromJson(Map<String, dynamic> json) {
    return Period(
      start: json['start'] as String?,
      end: json['end'] as String?,
      granularity: json['granularity'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'start': start,
      'end': end,
      'granularity': granularity,
    };
  }
}


class ActiveUsers {
  final int? current;
  final int? previous;
  final double? change;

  ActiveUsers({
    this.current,
    this.previous,
    this.change,
  });

  factory ActiveUsers.fromJson(Map<String, dynamic> json) {
    return ActiveUsers(
      current: json['current'] as int?,
      previous: json['previous'] as int?,
      change: json['change'] as double?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'current': current,
      'previous': previous,
      'change': change,
    };
  }
}


class ApiRequests {
  final int? current;
  final int? previous;
  final double? change;

  ApiRequests({
    this.current,
    this.previous,
    this.change,
  });

  factory ApiRequests.fromJson(Map<String, dynamic> json) {
    return ApiRequests(
      current: json['current'] as int?,
      previous: json['previous'] as int?,
      change: json['change'] as double?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'current': current,
      'previous': previous,
      'change': change,
    };
  }
}


class AvgResponseTime {
  final double? current;
  final double? previous;
  final double? change;

  AvgResponseTime({
    this.current,
    this.previous,
    this.change,
  });

  factory AvgResponseTime.fromJson(Map<String, dynamic> json) {
    return AvgResponseTime(
      current: json['current'] as double?,
      previous: json['previous'] as double?,
      change: json['change'] as double?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'current': current,
      'previous': previous,
      'change': change,
    };
  }
}


class ErrorRate {
  final double? current;
  final double? previous;
  final double? change;

  ErrorRate({
    this.current,
    this.previous,
    this.change,
  });

  factory ErrorRate.fromJson(Map<String, dynamic> json) {
    return ErrorRate(
      current: json['current'] as double?,
      previous: json['previous'] as double?,
      change: json['change'] as double?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'current': current,
      'previous': previous,
      'change': change,
    };
  }
}


class TotalRevenue {
  final double? current;
  final double? previous;
  final double? change;

  TotalRevenue({
    this.current,
    this.previous,
    this.change,
  });

  factory TotalRevenue.fromJson(Map<String, dynamic> json) {
    return TotalRevenue(
      current: json['current'] as double?,
      previous: json['previous'] as double?,
      change: json['change'] as double?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'current': current,
      'previous': previous,
      'change': change,
    };
  }
}


class Metrics {
  final ActiveUsers?  activeUsers;
  final ApiRequests?  apiRequests;
  final AvgResponseTime?  avgResponseTime;
  final ErrorRate?  errorRate;
  final TotalRevenue?  totalRevenue;

  Metrics({
    this.activeUsers,
    this.apiRequests,
    this.avgResponseTime,
    this.errorRate,
    this.totalRevenue,
  });

  factory Metrics.fromJson(Map<String, dynamic> json) {
    return Metrics(
      activeUsers: json['activeUsers'] != null ? ActiveUsers.fromJson(json['activeUsers'] as Map<String, dynamic>) : null,
      apiRequests: json['apiRequests'] != null ? ApiRequests.fromJson(json['apiRequests'] as Map<String, dynamic>) : null,
      avgResponseTime: json['avgResponseTime'] != null ? AvgResponseTime.fromJson(json['avgResponseTime'] as Map<String, dynamic>) : null,
      errorRate: json['errorRate'] != null ? ErrorRate.fromJson(json['errorRate'] as Map<String, dynamic>) : null,
      totalRevenue: json['totalRevenue'] != null ? TotalRevenue.fromJson(json['totalRevenue'] as Map<String, dynamic>) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'activeUsers': activeUsers?.toJson(),
      'apiRequests': apiRequests?.toJson(),
      'avgResponseTime': avgResponseTime?.toJson(),
      'errorRate': errorRate?.toJson(),
      'totalRevenue': totalRevenue?.toJson(),
    };
  }
}


class DailyBreakdown {
  final String? date;
  final int? requests;
  final int? errors;
  final double? avgMs;
  final int? users;

  DailyBreakdown({
    this.date,
    this.requests,
    this.errors,
    this.avgMs,
    this.users,
  });

  factory DailyBreakdown.fromJson(Map<String, dynamic> json) {
    return DailyBreakdown(
      date: json['date'] as String?,
      requests: json['requests'] as int?,
      errors: json['errors'] as int?,
      avgMs: json['avgMs'] as double?,
      users: json['users'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'requests': requests,
      'errors': errors,
      'avgMs': avgMs,
      'users': users,
    };
  }
}


class TopEndpoint {
  final String? path;
  final String? method;
  final int? count;
  final double? avgMs;
  final double? errorPct;

  TopEndpoint({
    this.path,
    this.method,
    this.count,
    this.avgMs,
    this.errorPct,
  });

  factory TopEndpoint.fromJson(Map<String, dynamic> json) {
    return TopEndpoint(
      path: json['path'] as String?,
      method: json['method'] as String?,
      count: json['count'] as int?,
      avgMs: json['avgMs'] as double?,
      errorPct: json['errorPct'] as double?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'path': path,
      'method': method,
      'count': count,
      'avgMs': avgMs,
      'errorPct': errorPct,
    };
  }
}


class AnalyticsResponse {
  final Period?  period;
  final Metrics?  metrics;
  final List<DailyBreakdown>?  dailyBreakdown;
  final List<TopEndpoint>?  topEndpoints;

  AnalyticsResponse({
    this.period,
    this.metrics,
    this.dailyBreakdown,
    this.topEndpoints,
  });

  factory AnalyticsResponse.fromJson(Map<String, dynamic> json) {
    return AnalyticsResponse(
      period: json['period'] != null ? Period.fromJson(json['period'] as Map<String, dynamic>) : null,
      metrics: json['metrics'] != null ? Metrics.fromJson(json['metrics'] as Map<String, dynamic>) : null,
      dailyBreakdown: (json['dailyBreakdown'] as List<dynamic>?)?.map((e) => DailyBreakdown.fromJson(e as Map<String, dynamic>)).toList(),
      topEndpoints: (json['topEndpoints'] as List<dynamic>?)?.map((e) => TopEndpoint.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'period': period?.toJson(),
      'metrics': metrics?.toJson(),
      'dailyBreakdown': dailyBreakdown,
      'topEndpoints': topEndpoints,
    };
  }
}
