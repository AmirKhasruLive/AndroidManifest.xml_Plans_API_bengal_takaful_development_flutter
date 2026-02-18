import 'package:flutter/material.dart';
import '../../data/models/plan_model.dart';
import '../../data/plan_api_service.dart';

class PlanProvider extends ChangeNotifier {
  List<PlanModel> plans = [];
  bool isLoading = false;
  String? error;

  Future<void> loadPlans() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      plans = await PlanApiService.fetchPlans();
    } catch (e) {
      error = e.toString();
      plans = [];
    }

    isLoading = false;
    notifyListeners();
  }
}