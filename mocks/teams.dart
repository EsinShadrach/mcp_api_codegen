class Lead {
  final String? id;
  final String? name;
  final String? email;

  Lead({
    this.id,
    this.name,
    this.email,
  });

  factory Lead.fromJson(Map<String, dynamic> json) {
    return Lead(
      id: json['id'] as String?,
      name: json['name'] as String?,
      email: json['email'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
    };
  }
}


class Metadata {
  final String? channel;
  final String? standupTime;
  final int? sprintLength;
  final List<String>? repos;

  Metadata({
    this.channel,
    this.standupTime,
    this.sprintLength,
    this.repos,
  });

  factory Metadata.fromJson(Map<String, dynamic> json) {
    return Metadata(
      channel: json['channel'] as String?,
      standupTime: json['standupTime'] as String?,
      sprintLength: json['sprintLength'] as int?,
      repos: (json['repos'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'channel': channel,
      'standupTime': standupTime,
      'sprintLength': sprintLength,
      'repos': repos,
    };
  }
}


class Member {
  final String? id;
  final String? name;
  final String? role;
  final String? joinedAt;

  Member({
    this.id,
    this.name,
    this.role,
    this.joinedAt,
  });

  factory Member.fromJson(Map<String, dynamic> json) {
    return Member(
      id: json['id'] as String?,
      name: json['name'] as String?,
      role: json['role'] as String?,
      joinedAt: json['joinedAt'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'role': role,
      'joinedAt': joinedAt,
    };
  }
}


class Team {
  final String? id;
  final String? name;
  final String? description;
  final Lead?  lead;
  final int? memberCount;
  final int? projectsCount;
  final List<String>? tags;
  final Metadata?  metadata;
  final List<Member>?  members;
  final String? createdAt;

  Team({
    this.id,
    this.name,
    this.description,
    this.lead,
    this.memberCount,
    this.projectsCount,
    this.tags,
    this.metadata,
    this.members,
    this.createdAt,
  });

  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      id: json['id'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      lead: json['lead'] != null ? Lead.fromJson(json['lead'] as Map<String, dynamic>) : null,
      memberCount: json['memberCount'] as int?,
      projectsCount: json['projectsCount'] as int?,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
      metadata: json['metadata'] != null ? Metadata.fromJson(json['metadata'] as Map<String, dynamic>) : null,
      members: (json['members'] as List<dynamic>?)?.map((e) => Member.fromJson(e as Map<String, dynamic>)).toList(),
      createdAt: json['createdAt'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'lead': lead?.toJson(),
      'memberCount': memberCount,
      'projectsCount': projectsCount,
      'tags': tags,
      'metadata': metadata?.toJson(),
      'members': members,
      'createdAt': createdAt,
    };
  }
}


class TeamsResponse {
  final List<Team>?  teams;

  TeamsResponse({
    this.teams,
  });

  factory TeamsResponse.fromJson(Map<String, dynamic> json) {
    return TeamsResponse(
      teams: (json['teams'] as List<dynamic>?)?.map((e) => Team.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'teams': teams,
    };
  }
}
