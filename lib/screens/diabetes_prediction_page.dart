import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/api_service.dart';

class DiabetesPredictionPage extends StatefulWidget {
  const DiabetesPredictionPage({super.key});

  @override
  State<DiabetesPredictionPage> createState() => _DiabetesPredictionPageState();
}

class _DiabetesPredictionPageState extends State<DiabetesPredictionPage> {
  final user = FirebaseAuth.instance.currentUser;
  final _formKey = GlobalKey<FormState>();

  // Text controllers for diabetes dataset fields
  final TextEditingController pregnanciesController = TextEditingController();
  final TextEditingController glucoseController = TextEditingController();
  final TextEditingController bloodPressureController = TextEditingController(); // renamed
  final TextEditingController skinThicknessController = TextEditingController();
  final TextEditingController insulinController = TextEditingController();
  final TextEditingController bmiController = TextEditingController();
  final TextEditingController diabetesPedigreeController = TextEditingController(); // renamed
  final TextEditingController ageController = TextEditingController();

  bool isPredicting = false;
  String? predictionResult;

  Future<void> _predictDiabetes() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      setState(() {
        isPredicting = true;
        predictionResult = null;
      });

      final result = await ApiService.predictDiabetes(
        pregnancies: int.parse(pregnanciesController.text),
        glucose: double.parse(glucoseController.text),
        bloodPressure: double.parse(bloodPressureController.text),       // fixed
        skinThickness: double.parse(skinThicknessController.text),
        insulin: double.parse(insulinController.text),
        bmi: double.parse(bmiController.text),
        diabetesPedigree: double.parse(diabetesPedigreeController.text),  // fixed
        age: int.parse(ageController.text),
      );

      setState(() {
        predictionResult = result['prediction'] != null
            ? "${result['prediction']} (Risk: ${result['probability']}%)"
            : 'No result';
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("❌ Error: $e"),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() => isPredicting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final displayName = user?.displayName ?? "User";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Diabetes Prediction"),
        backgroundColor: Colors.green.shade700,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF81C784), Color(0xFFA5D6A7)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Card(
              color: Colors.white.withOpacity(0.95),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 8,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Column(
                          children: [
                            const Icon(Icons.bloodtype,
                                color: Colors.red, size: 60),
                            const SizedBox(height: 10),
                            Text(
                              "Hello, $displayName 🩸",
                              style: const TextStyle(
                                  fontSize: 22, fontWeight: FontWeight.bold),
                            ),
                            const Text(
                              "Enter your health details below",
                              style: TextStyle(color: Colors.black54),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 25),

                      // Input fields as per diabetes dataset
                      _buildTextField(
                          pregnanciesController, "Pregnancies (times)"),
                      _buildTextField(glucoseController, "Glucose (mg/dL)"),
                      _buildTextField(
                          bloodPressureController, "Blood Pressure (mm Hg)"),
                      _buildTextField(skinThicknessController,
                          "Skin Thickness (mm)"),
                      _buildTextField(insulinController, "Insulin (µU/mL)"),
                      _buildTextField(bmiController, "BMI"),
                      _buildTextField(diabetesPedigreeController,
                          "Diabetes Pedigree Function (DPF)"),
                      _buildTextField(ageController, "Age (years)"),

                      const SizedBox(height: 30),
                      Center(
                        child: ElevatedButton.icon(
                          onPressed: isPredicting ? null : _predictDiabetes,
                          icon: const Icon(Icons.health_and_safety),
                          label: Text(isPredicting
                              ? "Predicting..."
                              : "Predict Diabetes"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green.shade700,
                            minimumSize: const Size(220, 50),
                            textStyle: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),
                      ),

                      if (predictionResult != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: Card(
                            color: Colors.teal.shade50,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15)),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Center(
                                child: Text(
                                  "Prediction: $predictionResult",
                                  style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Reusable text field widget
  Widget _buildTextField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: TextInputType.number,
        validator: (val) => val == null || val.isEmpty ? "Required" : null,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.green.shade50,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}
