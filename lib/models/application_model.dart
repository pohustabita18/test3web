enum AppStatus { pending, accepted, rejected, withdrawn, completed }

class ApplicationModel {
  final String id;
  final String campaignId;
  final String creatorId;
  final String message;
  final AppStatus status;
  final DateTime appliedAt;

  ApplicationModel({
    required this.id,
    required this.campaignId,
    required this.creatorId,
    required this.message,
    required this.status,
    required this.appliedAt,
  });

  factory ApplicationModel.fromMap(Map<String, dynamic> map, String id) {
    return ApplicationModel(
      id: id,
      campaignId: map['campaignId'] ?? '',
      creatorId: map['creatorId'] ?? '',
      message: map['message'] ?? '',
      status: AppStatus.values.firstWhere(
        (e) => e.toString().split('.').last == map['status'],
        orElse: () => AppStatus.pending,
      ),
      appliedAt: map['appliedAt'] != null
          ? (map['appliedAt'] as dynamic).toDate()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'campaignId': campaignId,
      'creatorId': creatorId,
      'message': message,
      'status': status.toString().split('.').last,
      'appliedAt': appliedAt,
    };
  }
}
