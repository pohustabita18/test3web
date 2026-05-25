enum CampaignStatus { active, paused, completed }

class CampaignModel {
  final String id;
  final String brandId;
  final String title;
  final String description;
  final double budget;
  final String contentType;
  final String criteria;
  final DateTime deadline;
  final CampaignStatus status;
  final List<String> imageUrls;

  CampaignModel({
    required this.id,
    required this.brandId,
    required this.title,
    required this.description,
    required this.budget,
    required this.contentType,
    required this.criteria,
    required this.deadline,
    required this.status,
    required this.imageUrls,
  });

  factory CampaignModel.fromMap(Map<String, dynamic> map, String id) {
    return CampaignModel(
      id: id,
      brandId: map['brandId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      budget: (map['budget'] ?? 0.0).toDouble(),
      contentType: map['contentType'] ?? '',
      criteria: map['criteria'] ?? '',
      deadline: map['deadline'] != null
          ? (map['deadline'] as dynamic).toDate()
          : DateTime.now(),
      status: CampaignStatus.values.firstWhere(
        (e) => e.toString().split('.').last == map['status'],
        orElse: () => CampaignStatus.active,
      ),
      imageUrls: List<String>.from(map['imageUrls'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'brandId': brandId,
      'title': title,
      'description': description,
      'budget': budget,
      'contentType': contentType,
      'criteria': criteria,
      'deadline': deadline,
      'status': status.toString().split('.').last,
      'imageUrls': imageUrls,
    };
  }
}
