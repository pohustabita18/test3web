import 'package:flutter/material.dart';
import '../models/campaign_model.dart';
import '../services/firestore_service.dart';

class CampaignProvider with ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  List<CampaignModel> _campaigns = [];
  bool _isLoading = false;

  List<CampaignModel> get campaigns => _campaigns;
  bool get isLoading => _isLoading;

  // Pentru Creatori: descarcă toate campaniile active de pe platformă
  void fetchAllActiveCampaigns() {
    _isLoading = true;
    _firestoreService.getAllCampaigns().listen((data) {
      _campaigns = data;
      _isLoading = false;
      notifyListeners();
    });
  }

  // Pentru Branduri: descarcă doar campaniile create de brandul curent
  void fetchBrandCampaigns(String brandId) {
    _isLoading = true;
    _firestoreService.getBrandCampaigns(brandId).listen((data) {
      _campaigns = data;
      _isLoading = false;
      notifyListeners();
    });
  }

  // Adaugă o campanie nouă în Firestore
  Future<void> addCampaign(CampaignModel campaign) async {
    await _firestoreService.createCampaign(campaign);
  }
}
