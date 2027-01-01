class Budget {
  final double? allocated;
  final double? spent;
  final String? currency;

  Budget({
    this.allocated,
    this.spent,
    this.currency,
  });

  factory Budget.fromJson(Map<String, dynamic> json) {
    return Budget(
      allocated: json['allocated'] as double?,
      spent: json['spent'] as double?,
      currency: json['currency'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'allocated': allocated,
      'spent': spent,
      'currency': currency,
    };
  }
}


class Task {
  final String? id;
  final String? title;
  final String? assignee;
  final String? status;
  final int? estimate;
  final List<String>? labels;

  Task({
    this.id,
    this.title,
    this.assignee,
    this.status,
    this.estimate,
    this.labels,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as String?,
      title: json['title'] as String?,
      assignee: json['assignee'] as String?,
      status: json['status'] as String?,
      estimate: json['estimate'] as int?,
      labels: (json['labels'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'assignee': assignee,
      'status': status,
      'estimate': estimate,
      'labels': labels,
    };
  }
}


class Collaborator {
  final String? userId;
  final String? permission;
  final String? addedAt;

  Collaborator({
    this.userId,
    this.permission,
    this.addedAt,
  });

  factory Collaborator.fromJson(Map<String, dynamic> json) {
    return Collaborator(
      userId: json['userId'] as String?,
      permission: json['permission'] as String?,
      addedAt: json['addedAt'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'permission': permission,
      'addedAt': addedAt,
    };
  }
}


class StatusHistory {
  final String? status;
  final String? changedAt;
  final String? changedBy;

  StatusHistory({
    this.status,
    this.changedAt,
    this.changedBy,
  });

  factory StatusHistory.fromJson(Map<String, dynamic> json) {
    return StatusHistory(
      status: json['status'] as String?,
      changedAt: json['changedAt'] as String?,
      changedBy: json['changedBy'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'changedAt': changedAt,
      'changedBy': changedBy,
    };
  }
}


class Project {
  final String? id;
  final String? title;
  final String? description;
  final String? status;
  final String? priority;
  final double? progress;
  final String? deadline;
  final String? teamId;
  final String? leadId;
  final Budget?  budget;
  final List<String>? tags;
  final List<Task>?  tasks;
  final List<Collaborator>?  collaborators;
  final List<StatusHistory>?  statusHistory;
  final String? createdAt;

  Project({
    this.id,
    this.title,
    this.description,
    this.status,
    this.priority,
    this.progress,
    this.deadline,
    this.teamId,
    this.leadId,
    this.budget,
    this.tags,
    this.tasks,
    this.collaborators,
    this.statusHistory,
    this.createdAt,
  });

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      id: json['id'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      status: json['status'] as String?,
      priority: json['priority'] as String?,
      progress: json['progress'] as double?,
      deadline: json['deadline'] as String?,
      teamId: json['teamId'] as String?,
      leadId: json['leadId'] as String?,
      budget: json['budget'] != null ? Budget.fromJson(json['budget'] as Map<String, dynamic>) : null,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
      tasks: (json['tasks'] as List<dynamic>?)?.map((e) => Task.fromJson(e as Map<String, dynamic>)).toList(),
      collaborators: (json['collaborators'] as List<dynamic>?)?.map((e) => Collaborator.fromJson(e as Map<String, dynamic>)).toList(),
      statusHistory: (json['statusHistory'] as List<dynamic>?)?.map((e) => StatusHistory.fromJson(e as Map<String, dynamic>)).toList(),
      createdAt: json['createdAt'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'status': status,
      'priority': priority,
      'progress': progress,
      'deadline': deadline,
      'teamId': teamId,
      'leadId': leadId,
      'budget': budget?.toJson(),
      'tags': tags,
      'tasks': tasks,
      'collaborators': collaborators,
      'statusHistory': statusHistory,
      'createdAt': createdAt,
    };
  }
}


class ProjectsResponse {
  final List<Project>?  projects;

  ProjectsResponse({
    this.projects,
  });

  factory ProjectsResponse.fromJson(Map<String, dynamic> json) {
    return ProjectsResponse(
      projects: (json['projects'] as List<dynamic>?)?.map((e) => Project.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'projects': projects,
    };
  }
}
