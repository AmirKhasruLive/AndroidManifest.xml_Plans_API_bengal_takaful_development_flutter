import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models/plan_model.dart';

class PlanApiService {
  static const String _url =
      "https://www.bilil.net:8999/api/common-dropdowns/get-plans";

  static Future<List<PlanModel>> fetchPlans() async {
    final response = await http.post(
      Uri.parse(_url),
      headers: {
        "Accept": "application/json",
      },
    );

    if (response.statusCode != 200) {
      throw Exception(
          "Server Error: ${response.statusCode}");
    }

    final decoded = jsonDecode(response.body);

    if (decoded is Map && decoded.containsKey("data")) {
      final List list = decoded["data"];
      return list.map((e) => PlanModel.fromJson(e)).toList();
    }

    if (decoded is List) {
      return decoded
          .map((e) => PlanModel.fromJson(e))
          .toList();
    }

    throw Exception("Unexpected response format");
  }
}