import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/brand_model.dart';
import '../models/creator_model.dart';
import '../models/campaign_model.dart';
import '../models/application_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // --- PROFILURI ---
  Future<void> saveBrandProfile(BrandModel brand) async {
    await _db.collection('brand_profiles').doc(brand.uid).set(brand.toMap());
    await _db.collection('users').doc(brand.uid).update({
      'isProfileComplete': true,
    });
  }

  Future<void> saveCreatorProfile(CreatorModel creator) async {
    await _db
        .collection('creator_profiles')
        .doc(creator.uid)
        .set(creator.toMap());
    await _db.collection('users').doc(creator.uid).update({
      'isProfileComplete': true,
    });
  }

  Future<DocumentSnapshot> getUserData(String uid) async {
    return await _db.collection('users').doc(uid).get();
  }

  // --- CAMPANII ---
  Future<void> createCampaign(CampaignModel campaign) async {
    await _db.collection('campaigns').add(campaign.toMap());
  }

  Stream<List<CampaignModel>> getBrandCampaigns(String brandId) {
    return _db
        .collection('campaigns')
        .where('brandId', isEqualTo: brandId)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => CampaignModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }

  Stream<List<CampaignModel>> getAllCampaigns() {
    return _db
        .collection('campaigns')
        .where('status', isEqualTo: 'active')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => CampaignModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }

  // --- APLICAȚII ---
  Future<void> applyToCampaign(ApplicationModel app) async {
    await _db.collection('applications').add(app.toMap());
  }

  Stream<List<ApplicationModel>> getCampaignApplicants(String campaignId) {
    return _db
        .collection('applications')
        .where('campaignId', isEqualTo: campaignId)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => ApplicationModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }

  Future<void> updateApplicationStatus(String appId, String status) async {
    await _db.collection('applications').doc(appId).update({'status': status});
  }

  Future<void> withdrawApplication(String appId) async {
    await _db.collection('applications').doc(appId).update({
      'status': 'withdrawn',
    });
  }

  Future<void> sendMessage({
    required String senderId,
    required String receiverId,
    required String content,
  }) async {
    await _db.collection('messages').add({
      'senderId': senderId,
      'receiverId': receiverId,
      'content': content,
      'timestamp': Timestamp.now(),
    });
  }

  Stream<QuerySnapshot> getMessages() {
    return _db.collection('messages').orderBy('timestamp').snapshots();
  }
}
