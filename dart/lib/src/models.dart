/// Response models for the SEO Data Scraper API.

/// API Response wrapper.
class SeoscraperResponse {
  final String status;
  final dynamic error;
  final SeoscraperData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  SeoscraperResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory SeoscraperResponse.fromJson(Map<String, dynamic> json) => SeoscraperResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? SeoscraperData.fromJson(json['data']) : null,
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

/// Response data for the SEO Data Scraper API.

class SeoscraperData {
  String? url;
  String? title;
  String? description;
  String? keywords;
  String? author;
  String? canonical;
  String? ogTitle;
  String? ogDescription;
  String? ogImage;
  String? ogUrl;
  String? ogType;
  String? ogSiteName;
  String? twitterCard;
  String? twitterTitle;
  String? twitterDescription;
  String? twitterImage;
  String? twitterSite;
  String? robots;
  String? viewport;
  String? charset;
  num? titleRelevance;
  num? descriptionRelevance;

  SeoscraperData({
    this.url,
    this.title,
    this.description,
    this.keywords,
    this.author,
    this.canonical,
    this.ogTitle,
    this.ogDescription,
    this.ogImage,
    this.ogUrl,
    this.ogType,
    this.ogSiteName,
    this.twitterCard,
    this.twitterTitle,
    this.twitterDescription,
    this.twitterImage,
    this.twitterSite,
    this.robots,
    this.viewport,
    this.charset,
    this.titleRelevance,
    this.descriptionRelevance,
  });

  factory SeoscraperData.fromJson(Map<String, dynamic> json) => SeoscraperData(
      url: json['url'],
      title: json['title'],
      description: json['description'],
      keywords: json['keywords'],
      author: json['author'],
      canonical: json['canonical'],
      ogTitle: json['og:title'],
      ogDescription: json['og:description'],
      ogImage: json['og:image'],
      ogUrl: json['og:url'],
      ogType: json['og:type'],
      ogSiteName: json['og:site_name'],
      twitterCard: json['twitter:card'],
      twitterTitle: json['twitter:title'],
      twitterDescription: json['twitter:description'],
      twitterImage: json['twitter:image'],
      twitterSite: json['twitter:site'],
      robots: json['robots'],
      viewport: json['viewport'],
      charset: json['charset'],
      titleRelevance: json['titleRelevance'],
      descriptionRelevance: json['descriptionRelevance'],
    );
}

class SeoscraperRequest {
  String url;

  SeoscraperRequest({
    required this.url,
  });

  Map<String, dynamic> toJson() => {
      'url': url,
    };
}
