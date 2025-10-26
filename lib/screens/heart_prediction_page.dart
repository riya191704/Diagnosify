import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/api_service.dart';

class HeartPredictionPage extends StatefulWidget {
  const HeartPredictionPage({super.key});

  @override
  State<HeartPredictionPage> createState() => _HeartPredictionPageState();
}

class _HeartPredictionPageState extends State<HeartPredictionPage> {
  final user = FirebaseAuth.instance.currentUser;
  final _formKey = GlobalKey<FormState>();

  // Text Controllers for numeric fields
  final TextEditingController ageController = TextEditingController();
  final TextEditingController bpController = TextEditingController();
  final TextEditingController cholController = TextEditingController();
  final TextEditingController fbsController = TextEditingController();
  final TextEditingController maxHrController = TextEditingController();
  final TextEditingController stDepressionController = TextEditingController();
  final TextEditingController vesselsController = TextEditingController();

  // Dropdowns
  int sex = 1;
  int chestPainType = 1;
  int ekgResults = 0;
  int exerciseAngina = 0;
  int slopeOfSt = 1;
  int thallium = 3;

  bool isPredicting = false;
  String? predictionResult;

  Future<void> _predictHeartDisease() async {
    if (!_formKey.currentState!.validate()) return;

    final int? age = int.tryParse(ageController.text);
    final int? bp = int.tryParse(bpController.text);
    final int? chol = int.tryParse(cholController.text);
    final int? fbs = int.tryParse(fbsController.text);
    final int? maxHr = int.tryParse(maxHrController.text);
    final double? stDep = double.tryParse(stDepressionController.text);
    final int? vessels = int.tryParse(vesselsController.text);

    if ([age, bp, chol, fbs, maxHr, stDep, vessels].contains(null)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("❌ Please fill all numeric fields correctly."),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      isPredicting = true;
      predictionResult = null;
    });

    try {
      final result = await ApiService.predictHeartDisease(
        age: age!,
        sex: sex,
        chestPainType: chestPainType,
        bp: bp!,
        cholesterol: chol!,
        fbsOver120: fbs!,
        ekgResults: ekgResults,
        maxHr: maxHr!,
        exerciseAngina: exerciseAngina,
        stDepression: stDep!,
        slopeOfSt: slopeOfSt,
        numberOfVesselsFluro: vessels!,
        thallium: thallium,
      );

      setState(() {
        final probability = result['probability'] != null
            ? "${result['probability']}%"
            : "N/A";
        predictionResult = "${result['prediction']} (Risk: $probability)";
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("❌ API Error: $e"),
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
        title: const Text("Heart Disease Prediction"),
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
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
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
                            const Icon(Icons.favorite, color: Colors.red, size: 60),
                            const SizedBox(height: 10),
                            Text(
                              "Hello, $displayName ❤️",
                              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                            ),
                            const Text(
                              "Enter your health details below",
                              style: TextStyle(color: Colors.black54),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 25),

                      // Input fields in the same order as CSV
                      _buildTextField(ageController, "Age (yrs)"),

                      _buildIntDropdown("Sex:", sex, [
                        const DropdownMenuItem(value: 1, child: Text("Male (1)")),
                        const DropdownMenuItem(value: 0, child: Text("Female (0)")),
                      ], (val) => setState(() => sex = val ?? 1)),

                      _buildIntDropdown("Chest Pain Type (1–4):", chestPainType, [
                        const DropdownMenuItem(value: 1, child: Text("Typical Angina (1)")),
                        const DropdownMenuItem(value: 2, child: Text("Atypical Angina (2)")),
                        const DropdownMenuItem(value: 3, child: Text("Non-anginal (3)")),
                        const DropdownMenuItem(value: 4, child: Text("Asymptomatic (4)")),
                      ], (val) => setState(() => chestPainType = val ?? 1)),

                      _buildTextField(bpController, "BP (Resting Blood Pressure)"),
                      _buildTextField(cholController, "Cholesterol (mg/dl)"),
                      _buildTextField(fbsController, "FBS over 120 (1=Yes, 0=No)"),

                      _buildIntDropdown("EKG Results (0–2):", ekgResults, [
                        const DropdownMenuItem(value: 0, child: Text("Normal (0)")),
                        const DropdownMenuItem(value: 1, child: Text("ST-T Abnormality (1)")),
                        const DropdownMenuItem(value: 2, child: Text("LV Hypertrophy (2)")),
                      ], (val) => setState(() => ekgResults = val ?? 0)),

                      _buildTextField(maxHrController, "Max Heart Rate"),

                      _buildIntDropdown("Exercise Angina (1=Yes, 0=No):", exerciseAngina, [
                        const DropdownMenuItem(value: 1, child: Text("Yes (1)")),
                        const DropdownMenuItem(value: 0, child: Text("No (0)")),
                      ], (val) => setState(() => exerciseAngina = val ?? 0)),

                      _buildTextField(stDepressionController, "ST Depression"),
                      _buildIntDropdown("Slope of ST (1–3):", slopeOfSt, [
                        const DropdownMenuItem(value: 1, child: Text("Upsloping (1)")),
                        const DropdownMenuItem(value: 2, child: Text("Flat (2)")),
                        const DropdownMenuItem(value: 3, child: Text("Downsloping (3)")),
                      ], (val) => setState(() => slopeOfSt = val ?? 1)),

                      _buildTextField(vesselsController, "Number of Vessels Fluro (0–3)"),

                      _buildIntDropdown("Thallium (3,6,7):", thallium, [
                        const DropdownMenuItem(value: 3, child: Text("Normal (3)")),
                        const DropdownMenuItem(value: 6, child: Text("Fixed Defect (6)")),
                        const DropdownMenuItem(value: 7, child: Text("Reversible Defect (7)")),
                      ], (val) => setState(() => thallium = val ?? 3)),

                      const SizedBox(height: 30),
                      Center(
                        child: ElevatedButton.icon(
                          onPressed: isPredicting ? null : _predictHeartDisease,
                          icon: const Icon(Icons.monitor_heart),
                          label: Text(isPredicting ? "Predicting..." : "Predict Heart Disease"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green.shade700,
                            minimumSize: const Size(220, 50),
                            textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          ),
                        ),
                      ),

                      if (predictionResult != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: Card(
                            color: Colors.green.shade50,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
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

  // Reusable dropdown widget
  Widget _buildIntDropdown(String label, int value,
      List<DropdownMenuItem<int>> items, void Function(int?) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.green.shade50,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<int>(
            value: value,
            isExpanded: true,
            items: items,
            onChanged: onChanged,
          ),
        ),
      ),
    );
  }
}
