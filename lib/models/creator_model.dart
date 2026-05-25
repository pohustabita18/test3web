class CreatorModel {
  final String uid;
  final String name;
  final String niche;
  final List<String> platforms;
  final int followers;
  final double engagementRate;
  final List<String> samplePosts;
  final String mediaKitUrl;

  CreatorModel({
    required this.uid,
    required this.name,
    required this.niche,
    required this.platforms,
    required this.followers,
    required this.engagementRate,
    required this.samplePosts,
    required this.mediaKitUrl,
  });

  factory CreatorModel.fromMap(Map<String, dynamic> map, String id) {
    return CreatorModel(
      uid: id,
      name: map['name'] ?? '',
      niche: map['niche'] ?? '',
      platforms: List<String>.from(map['platforms'] ?? []),
      followers: map['followers'] ?? 0,
      engagementRate: (map['engagementRate'] ?? 0.0).toDouble(),
      samplePosts: List<String>.from(map['samplePosts'] ?? []),
      mediaKitUrl: map['mediaKitUrl'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'niche': niche,
      'platforms': platforms,
      'followers': followers,
      'engagementRate': engagementRate,
      'samplePosts': samplePosts,
      'mediaKitUrl': mediaKitUrl,
    };
  }
}
