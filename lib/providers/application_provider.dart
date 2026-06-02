import 'package:flutter/material.dart';
import '../models/application_model.dart';
import '../services/firestore_service.dart';

class ApplicationProvider with ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  List<ApplicationModel> _applicants = [];
  bool _isLoading = false;

  List<ApplicationModel> get applicants => _applicants;
  bool get isLoading => _isLoading;

  // Pentru Branduri: aduce lista de influenceri care au aplicat la o anumită campanie
  void fetchApplicantsForCampaign(String campaignId) {
    _isLoading = true;
    _firestoreService.getCampaignApplicants(campaignId).listen((data) {
      _applicants = data;
      _isLoading = false;
      notifyListeners();
    });
  }

  Future<void> withdrawApplication(String appId) async {
    await _firestoreService.withdrawApplication(appId);
    notifyListeners();
  }

  // Pentru Creatori: trimite o cerere de înscriere la o campanie
  Future<void> apply(ApplicationModel application) async {
    await _firestoreService.applyToCampaign(application);
  }

  // Pentru Branduri: acceptă sau respinge o aplicație (schimbă statusul)
  Future<void> updateStatus(String appId, AppStatus status) async {
    await _firestoreService.updateApplicationStatus(
      appId,
      status.toString().split('.').last,
    );
  }
}
