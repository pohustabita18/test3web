class BrandModel {
  final String uid;
  final String companyName;
  final String logoUrl;
  final String description;
  final String domain;
  final String targetAudience;
  final double budget;
  final String website;

  BrandModel({
    required this.uid,
    required this.companyName,
    required this.logoUrl,
    required this.description,
    required this.domain,
    required this.targetAudience,
    required this.budget,
    required this.website,
  });

  factory BrandModel.fromMap(Map<String, dynamic> map, String id) {
    return BrandModel(
      uid: id,
      companyName: map['companyName'] ?? '',
      logoUrl: map['logoUrl'] ?? '',
      description: map['description'] ?? '',
      domain: map['domain'] ?? '',
      targetAudience: map['targetAudience'] ?? '',
      budget: (map['budget'] ?? 0.0).toDouble(),
      website: map['website'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'companyName': companyName,
      'logoUrl': logoUrl,
      'description': description,
      'domain': domain,
      'targetAudience': targetAudience,
      'budget': budget,
      'website': website,
    };
  }
}
