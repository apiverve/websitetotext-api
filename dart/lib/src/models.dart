/// Response models for the Website to Text API.

/// API Response wrapper.
class WebsitetotextResponse {
  final String status;
  final dynamic error;
  final WebsitetotextData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  WebsitetotextResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory WebsitetotextResponse.fromJson(Map<String, dynamic> json) => WebsitetotextResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? WebsitetotextData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Website to Text API.

class WebsitetotextData {
  dynamic date;
  String? description;
  String? title;
  String? titleAlt;
  String? text;
  String? language;
  dynamic publisher;
  String? url;

  WebsitetotextData({
    this.date,
    this.description,
    this.title,
    this.titleAlt,
    this.text,
    this.language,
    this.publisher,
    this.url,
  });

  factory WebsitetotextData.fromJson(Map<String, dynamic> json) => WebsitetotextData(
      date: json['date'],
      description: json['description'],
      title: json['title'],
      titleAlt: json['title_alt'],
      text: json['text'],
      language: json['language'],
      publisher: json['publisher'],
      url: json['url'],
    );
}

class WebsitetotextRequest {
  String url;

  WebsitetotextRequest({
    required this.url,
  });

  Map<String, dynamic> toJson() => {
      'url': url,
    };
}
