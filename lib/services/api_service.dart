import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  static const String baseUrl = "http://10.0.2.2:5000";

  // ================= HEART DISEASE =================
  static Future<Map<String, dynamic>> predictHeartDisease({
    required int age,
    required int sex,
    required int chestPainType,
    required int bp,
    required int cholesterol,
    required int fbsOver120,
    required int ekgResults,
    required int maxHr,
    required int exerciseAngina,
    required double stDepression,
    required int slopeOfSt,
    required int numberOfVesselsFluro,
    required int thallium,
  }) async {
    final url = Uri.parse("$baseUrl/predict_heart");

    final Map<String, dynamic> data = {
      "Age": age,
      "Sex": sex,
      "Chest pain type": chestPainType,
      "BP": bp,
      "Cholesterol": cholesterol,
      "FBS over 120": fbsOver120,
      "EKG results": ekgResults,
      "Max HR": maxHr,
      "Exercise angina": exerciseAngina,
      "ST depression": stDepression,
      "Slope of ST": slopeOfSt,
      "Number of vessels fluro": numberOfVesselsFluro,
      "Thallium": thallium,
    };

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: json.encode(data),
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Error ${response.statusCode}: ${response.body}");
    }
  }

  // ================= DIABETES =================
  static Future<Map<String, dynamic>> predictDiabetes({
    required int pregnancies,
    required double glucose,
    required double bloodPressure,
    required double skinThickness,
    required double insulin,
    required double bmi,
    required double diabetesPedigree,
    required int age,
  }) async {
    final url = Uri.parse("$baseUrl/predict_diabetes");

    final Map<String, dynamic> data = {
      "Pregnancies": pregnancies,
      "Glucose": glucose,
      "BloodPressure": bloodPressure,
      "SkinThickness": skinThickness,
      "Insulin": insulin,
      "BMI": bmi,
      "DiabetesPedigreeFunction": diabetesPedigree,
      "Age": age,
    };

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: json.encode(data),
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Error ${response.statusCode}: ${response.body}");
    }
  }

  // ================= BREAST CANCER =================
  static Future<Map<String, dynamic>> predictBreastCancer({
    required int age,
    required int race,
    required int maritalStatus,
    required int tStage,
    required int nStage,
    required int sixthStage,
    required int differentiate,
    required int grade,
    required int aStage,
    required int tumorSize,
    required int estrogenStatus,
    required int progesteroneStatus,
    required int regionalNodeExamined,
    required int regionalNodePositive,
    required int survivalMonths,
  }) async {
    final url = Uri.parse("$baseUrl/predict_breast_cancer");

    final Map<String, dynamic> data = {
      "Age": age,
      "Race": race,
      "Marital Status": maritalStatus,
      "T Stage": tStage,
      "N Stage": nStage,
      "6th Stage": sixthStage,
      "differentiate": differentiate,
      "Grade": grade,
      "A Stage": aStage,
      "Tumor Size": tumorSize,
      "Estrogen Status": estrogenStatus,
      "Progesterone Status": progesteroneStatus,
      "Regional Node Examined": regionalNodeExamined,
      "Reginol Node Positive": regionalNodePositive,
      "Survival Months": survivalMonths,
    };

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: json.encode(data),
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Error ${response.statusCode}: ${response.body}");
    }
  }
}