class MonthlyQuota {
  final int? apiCalls;
  final int? storageGb;
  final int? seats;

  MonthlyQuota({
    this.apiCalls,
    this.storageGb,
    this.seats,
  });

  factory MonthlyQuota.fromJson(Map<String, dynamic> json) {
    return MonthlyQuota(
      apiCalls: json['apiCalls'] as int?,
      storageGb: json['storageGb'] as int?,
      seats: json['seats'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'apiCalls': apiCalls,
      'storageGb': storageGb,
      'seats': seats,
    };
  }
}


class Usage {
  final int? apiCalls;
  final int? storageGb;
  final int? seats;

  Usage({
    this.apiCalls,
    this.storageGb,
    this.seats,
  });

  factory Usage.fromJson(Map<String, dynamic> json) {
    return Usage(
      apiCalls: json['apiCalls'] as int?,
      storageGb: json['storageGb'] as int?,
      seats: json['seats'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'apiCalls': apiCalls,
      'storageGb': storageGb,
      'seats': seats,
    };
  }
}


class PaymentMethod {
  final String? brand;
  final String? last4;
  final String? expiry;

  PaymentMethod({
    this.brand,
    this.last4,
    this.expiry,
  });

  factory PaymentMethod.fromJson(Map<String, dynamic> json) {
    return PaymentMethod(
      brand: json['brand'] as String?,
      last4: json['last4'] as String?,
      expiry: json['expiry'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'brand': brand,
      'last4': last4,
      'expiry': expiry,
    };
  }
}


class Billing {
  final String? cycle;
  final String? currency;
  final String? nextInvoice;
  final MonthlyQuota?  monthlyQuota;
  final Usage?  usage;
  final PaymentMethod?  paymentMethod;

  Billing({
    this.cycle,
    this.currency,
    this.nextInvoice,
    this.monthlyQuota,
    this.usage,
    this.paymentMethod,
  });

  factory Billing.fromJson(Map<String, dynamic> json) {
    return Billing(
      cycle: json['cycle'] as String?,
      currency: json['currency'] as String?,
      nextInvoice: json['nextInvoice'] as String?,
      monthlyQuota: json['monthlyQuota'] != null ? MonthlyQuota.fromJson(json['monthlyQuota'] as Map<String, dynamic>) : null,
      usage: json['usage'] != null ? Usage.fromJson(json['usage'] as Map<String, dynamic>) : null,
      paymentMethod: json['paymentMethod'] != null ? PaymentMethod.fromJson(json['paymentMethod'] as Map<String, dynamic>) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cycle': cycle,
      'currency': currency,
      'nextInvoice': nextInvoice,
      'monthlyQuota': monthlyQuota?.toJson(),
      'usage': usage?.toJson(),
      'paymentMethod': paymentMethod?.toJson(),
    };
  }
}


class FeatureFlags {
  final bool? betaAiAssistant;
  final bool? newDashboard;
  final bool? advancedAnalytics;
  final bool? webhooksV2;

  FeatureFlags({
    this.betaAiAssistant,
    this.newDashboard,
    this.advancedAnalytics,
    this.webhooksV2,
  });

  factory FeatureFlags.fromJson(Map<String, dynamic> json) {
    return FeatureFlags(
      betaAiAssistant: json['betaAiAssistant'] as bool?,
      newDashboard: json['newDashboard'] as bool?,
      advancedAnalytics: json['advancedAnalytics'] as bool?,
      webhooksV2: json['webhooksV2'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'betaAiAssistant': betaAiAssistant,
      'newDashboard': newDashboard,
      'advancedAnalytics': advancedAnalytics,
      'webhooksV2': webhooksV2,
    };
  }
}


class Settings {
  final bool? ssoEnabled;
  final String? ssoProvider;
  final bool? darkModeDefault;
  final String? timezone;
  final List<String>? locales;
  final FeatureFlags?  featureFlags;

  Settings({
    this.ssoEnabled,
    this.ssoProvider,
    this.darkModeDefault,
    this.timezone,
    this.locales,
    this.featureFlags,
  });

  factory Settings.fromJson(Map<String, dynamic> json) {
    return Settings(
      ssoEnabled: json['ssoEnabled'] as bool?,
      ssoProvider: json['ssoProvider'] as String?,
      darkModeDefault: json['darkModeDefault'] as bool?,
      timezone: json['timezone'] as String?,
      locales: (json['locales'] as List<dynamic>?)?.map((e) => e as String).toList(),
      featureFlags: json['featureFlags'] != null ? FeatureFlags.fromJson(json['featureFlags'] as Map<String, dynamic>) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ssoEnabled': ssoEnabled,
      'ssoProvider': ssoProvider,
      'darkModeDefault': darkModeDefault,
      'timezone': timezone,
      'locales': locales,
      'featureFlags': featureFlags?.toJson(),
    };
  }
}


class Owner {
  final String? id;
  final String? name;
  final String? email;

  Owner({
    this.id,
    this.name,
    this.email,
  });

  factory Owner.fromJson(Map<String, dynamic> json) {
    return Owner(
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


class Organization {
  final String? id;
  final String? name;
  final String? slug;
  final String? plan;
  final Billing?  billing;
  final Settings?  settings;
  final String? createdAt;
  final Owner?  owner;

  Organization({
    this.id,
    this.name,
    this.slug,
    this.plan,
    this.billing,
    this.settings,
    this.createdAt,
    this.owner,
  });

  factory Organization.fromJson(Map<String, dynamic> json) {
    return Organization(
      id: json['id'] as String?,
      name: json['name'] as String?,
      slug: json['slug'] as String?,
      plan: json['plan'] as String?,
      billing: json['billing'] != null ? Billing.fromJson(json['billing'] as Map<String, dynamic>) : null,
      settings: json['settings'] != null ? Settings.fromJson(json['settings'] as Map<String, dynamic>) : null,
      createdAt: json['createdAt'] as String?,
      owner: json['owner'] != null ? Owner.fromJson(json['owner'] as Map<String, dynamic>) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'plan': plan,
      'billing': billing?.toJson(),
      'settings': settings?.toJson(),
      'createdAt': createdAt,
      'owner': owner?.toJson(),
    };
  }
}


class OrganizationsResponse {
  final List<Organization>?  organizations;
  final int? total;
  final int? limit;
  final int? offset;

  OrganizationsResponse({
    this.organizations,
    this.total,
    this.limit,
    this.offset,
  });

  factory OrganizationsResponse.fromJson(Map<String, dynamic> json) {
    return OrganizationsResponse(
      organizations: (json['organizations'] as List<dynamic>?)?.map((e) => Organization.fromJson(e as Map<String, dynamic>)).toList(),
      total: json['total'] as int?,
      limit: json['limit'] as int?,
      offset: json['offset'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'organizations': organizations,
      'total': total,
      'limit': limit,
      'offset': offset,
    };
  }
}
