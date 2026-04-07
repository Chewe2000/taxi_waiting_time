import 'dart:convert';
import 'dart:developer' as developer;

import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://192.168.134.20:5000";

  static Future<double> getWaitTime(Map<String, dynamic> inputData) async {
    final url = Uri.parse("$baseUrl/predict");

    // 🟡 DEBUG LOG — API call start
    developer.log("🌐 POST $url", name: "ApiService");
    developer.log("📦 Request body: ${json.encode(inputData)}", name: "ApiService");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: json.encode(inputData),
    );

    // 🟢 DEBUG LOG — API response
    developer.log("🔁 Response status: ${response.statusCode}", name: "ApiService");
    developer.log("📨 Response body: ${response.body}", name: "ApiService");

    if (response.statusCode == 200) {
      final result = json.decode(response.body);
      return result["predicted_wait_time"] * 1.0; // convert to double
    } else {
      throw Exception("Failed to get prediction: ${response.statusCode}");
    }
  }
}
