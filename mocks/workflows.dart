class Conditions {
  final int? requiredApprovals;
  final bool? requireCiPass;
  final String? branch;

  Conditions({
    this.requiredApprovals,
    this.requireCiPass,
    this.branch,
  });

  factory Conditions.fromJson(Map<String, dynamic> json) {
    return Conditions(
      requiredApprovals: json['requiredApprovals'] as int?,
      requireCiPass: json['requireCiPass'] as bool?,
      branch: json['branch'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'requiredApprovals': requiredApprovals,
      'requireCiPass': requireCiPass,
      'branch': branch,
    };
  }
}


class Trigger {
  final String? type$;
  final String? source;
  final List<String>? events;
  final Conditions?  conditions;

  Trigger({
    this.type$,
    this.source,
    this.events,
    this.conditions,
  });

  factory Trigger.fromJson(Map<String, dynamic> json) {
    return Trigger(
      type$: json['type'] as String?,
      source: json['source'] as String?,
      events: (json['events'] as List<dynamic>?)?.map((e) => e as String).toList(),
      conditions: json['conditions'] != null ? Conditions.fromJson(json['conditions'] as Map<String, dynamic>) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type$,
      'source': source,
      'events': events,
      'conditions': conditions?.toJson(),
    };
  }
}


class Step {
  final int? order;
  final String? name;
  final String? action;
  final int? timeout;
  final int? retries;
  final String? onFailure;

  Step({
    this.order,
    this.name,
    this.action,
    this.timeout,
    this.retries,
    this.onFailure,
  });

  factory Step.fromJson(Map<String, dynamic> json) {
    return Step(
      order: json['order'] as int?,
      name: json['name'] as String?,
      action: json['action'] as String?,
      timeout: json['timeout'] as int?,
      retries: json['retries'] as int?,
      onFailure: json['onFailure'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'order': order,
      'name': name,
      'action': action,
      'timeout': timeout,
      'retries': retries,
      'onFailure': onFailure,
    };
  }
}


class LastRun {
  final String? status;
  final String? startedAt;
  final String? completedAt;
  final String? commitSha;
  final String? triggeredBy;

  LastRun({
    this.status,
    this.startedAt,
    this.completedAt,
    this.commitSha,
    this.triggeredBy,
  });

  factory LastRun.fromJson(Map<String, dynamic> json) {
    return LastRun(
      status: json['status'] as String?,
      startedAt: json['startedAt'] as String?,
      completedAt: json['completedAt'] as String?,
      commitSha: json['commitSha'] as String?,
      triggeredBy: json['triggeredBy'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'startedAt': startedAt,
      'completedAt': completedAt,
      'commitSha': commitSha,
      'triggeredBy': triggeredBy,
    };
  }
}


class Stats {
  final int? totalRuns;
  final double? successRate;
  final double? avgDuration;
  final int? lastWeekRuns;

  Stats({
    this.totalRuns,
    this.successRate,
    this.avgDuration,
    this.lastWeekRuns,
  });

  factory Stats.fromJson(Map<String, dynamic> json) {
    return Stats(
      totalRuns: json['totalRuns'] as int?,
      successRate: json['successRate'] as double?,
      avgDuration: json['avgDuration'] as double?,
      lastWeekRuns: json['lastWeekRuns'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalRuns': totalRuns,
      'successRate': successRate,
      'avgDuration': avgDuration,
      'lastWeekRuns': lastWeekRuns,
    };
  }
}


class Workflow {
  final String? id;
  final String? name;
  final bool? enabled;
  final Trigger?  trigger;
  final List<Step>?  steps;
  final LastRun?  lastRun;
  final Stats?  stats;
  final String? createdAt;
  final String? updatedAt;

  Workflow({
    this.id,
    this.name,
    this.enabled,
    this.trigger,
    this.steps,
    this.lastRun,
    this.stats,
    this.createdAt,
    this.updatedAt,
  });

  factory Workflow.fromJson(Map<String, dynamic> json) {
    return Workflow(
      id: json['id'] as String?,
      name: json['name'] as String?,
      enabled: json['enabled'] as bool?,
      trigger: json['trigger'] != null ? Trigger.fromJson(json['trigger'] as Map<String, dynamic>) : null,
      steps: (json['steps'] as List<dynamic>?)?.map((e) => Step.fromJson(e as Map<String, dynamic>)).toList(),
      lastRun: json['lastRun'] != null ? LastRun.fromJson(json['lastRun'] as Map<String, dynamic>) : null,
      stats: json['stats'] != null ? Stats.fromJson(json['stats'] as Map<String, dynamic>) : null,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'enabled': enabled,
      'trigger': trigger?.toJson(),
      'steps': steps,
      'lastRun': lastRun?.toJson(),
      'stats': stats?.toJson(),
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}


class WorkflowsResponse {
  final List<Workflow>?  workflows;

  WorkflowsResponse({
    this.workflows,
  });

  factory WorkflowsResponse.fromJson(Map<String, dynamic> json) {
    return WorkflowsResponse(
      workflows: (json['workflows'] as List<dynamic>?)?.map((e) => Workflow.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'workflows': workflows,
    };
  }
}
