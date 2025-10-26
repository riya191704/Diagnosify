import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/api_service.dart';

class BreastPredictionPage extends StatefulWidget {
  const BreastPredictionPage({super.key});

  @override
  State<BreastPredictionPage> createState() => _BreastPredictionPageState();
}

class _BreastPredictionPageState extends State<BreastPredictionPage> {
  final user = FirebaseAuth.instance.currentUser;
  final _formKey = GlobalKey<FormState>();

  // Text controllers for numeric fields
  final TextEditingController ageController = TextEditingController();
  final TextEditingController tumorSizeController = TextEditingController();
  final TextEditingController regionalNodeExaminedController = TextEditingController();
  final TextEditingController regionalNodePositiveController = TextEditingController();
  final TextEditingController survivalMonthsController = TextEditingController();

  // Dropdowns
  String race = "White";
  String maritalStatus = "Married";
  String tStage = "T1";
  String nStage = "N0";
  String sixthStage = "I";
  String differentiate = "Well";
  int grade = 1;
  String aStage = "Regional";
  String estrogenStatus = "Positive";
  String progesteroneStatus = "Positive";

  bool isPredicting = false;
  String? predictionResult;

  // Dropdown to int mapping
  int mapRace(String val) => val == "White" ? 0 : val == "Black" ? 1 : 2;
  int mapMarital(String val) => val == "Married" ? 0 : val == "Single" ? 1 : val == "Divorced" ? 2 : 3;
  int mapTStage(String val) => {"T1":0,"T2":1,"T3":2,"T4":3}[val] ?? 0;
  int mapNStage(String val) => {"N0":0,"N1":1,"N2":2,"N3":3}[val] ?? 0;
  int mapSixthStage(String val) => {"I":0,"II":1,"III":2,"IV":3}[val] ?? 0;
  int mapDifferentiate(String val) => {"Well":0,"Moderate":1,"Poor":2}[val] ?? 0;
  int mapAStage(String val) => {"Local":0,"Regional":1,"Distant":2}[val] ?? 1;
  int mapStatus(String val) => val=="Positive"?1:0;

  Future<void> _predictBreastCancer() async {
    if (!_formKey.currentState!.validate()) return;

    final int? age = int.tryParse(ageController.text);
    final int? tumorSize = int.tryParse(tumorSizeController.text);
    final int? nodeExamined = int.tryParse(regionalNodeExaminedController.text);
    final int? nodePositive = int.tryParse(regionalNodePositiveController.text);
    final int? survivalMonths = int.tryParse(survivalMonthsController.text);

    if ([age, tumorSize, nodeExamined, nodePositive, survivalMonths].contains(null)) {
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
      final result = await ApiService.predictBreastCancer(
        age: age!,
        race: mapRace(race),
        maritalStatus: mapMarital(maritalStatus),
        tStage: mapTStage(tStage),
        nStage: mapNStage(nStage),
        sixthStage: mapSixthStage(sixthStage),
        differentiate: mapDifferentiate(differentiate),
        grade: grade,
        aStage: mapAStage(aStage),
        tumorSize: tumorSize!,
        estrogenStatus: mapStatus(estrogenStatus),
        progesteroneStatus: mapStatus(progesteroneStatus),
        regionalNodeExamined: nodeExamined!,
        regionalNodePositive: nodePositive!,
        survivalMonths: survivalMonths!,
      );

      setState(() {
        predictionResult = "${result['prediction']} (Risk: ${result['probability']}%)";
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
        title: const Text("Breast Cancer Prediction"),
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
                            const Icon(Icons.health_and_safety, color: Colors.pink, size: 60),
                            const SizedBox(height: 10),
                            Text(
                              "Hello, $displayName 💕",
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

                      _buildTextField(ageController, "Age"),

                      _buildStringDropdown("Race", race, ["White","Black","Other"], (val)=>setState(()=>race=val??"White")),
                      _buildStringDropdown("Marital Status", maritalStatus, ["Married","Single","Divorced","Widowed"], (val)=>setState(()=>maritalStatus=val??"Married")),
                      _buildStringDropdown("T Stage", tStage, ["T1","T2","T3","T4"], (val)=>setState(()=>tStage=val??"T1")),
                      _buildStringDropdown("N Stage", nStage, ["N0","N1","N2","N3"], (val)=>setState(()=>nStage=val??"N0")),
                      _buildStringDropdown("6th Stage", sixthStage, ["I","II","III","IV"], (val)=>setState(()=>sixthStage=val??"I")),
                      _buildStringDropdown("Differentiate", differentiate, ["Well","Moderate","Poor"], (val)=>setState(()=>differentiate=val??"Well")),
                      _buildIntDropdown("Grade", grade, [DropdownMenuItem(value:1,child:Text("1")),DropdownMenuItem(value:2,child:Text("2")),DropdownMenuItem(value:3,child:Text("3"))], (val)=>setState(()=>grade=val??1)),
                      _buildStringDropdown("A Stage", aStage, ["Regional","Distant","Local"], (val)=>setState(()=>aStage=val??"Regional")),
                      _buildTextField(tumorSizeController, "Tumor Size"),
                      _buildStringDropdown("Estrogen Status", estrogenStatus, ["Positive","Negative"], (val)=>setState(()=>estrogenStatus=val??"Positive")),
                      _buildStringDropdown("Progesterone Status", progesteroneStatus, ["Positive","Negative"], (val)=>setState(()=>progesteroneStatus=val??"Positive")),
                      _buildTextField(regionalNodeExaminedController, "Regional Node Examined"),
                      _buildTextField(regionalNodePositiveController, "Regional Node Positive"),
                      _buildTextField(survivalMonthsController, "Survival Months"),

                      const SizedBox(height: 30),
                      Center(
                        child: ElevatedButton.icon(
                          onPressed: isPredicting ? null : _predictBreastCancer,
                          icon: const Icon(Icons.monitor_heart),
                          label: Text(isPredicting ? "Predicting..." : "Predict Breast Cancer"),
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
                              color: Colors.green,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Center(
                                child: Text(
                                  "Prediction: $predictionResult",
                                  style: const TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Colors.pink),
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

  Widget _buildTextField(TextEditingController controller, String label) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      validator: (val)=>val==null||val.isEmpty?"Required":null,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.green.shade50,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );

  Widget _buildStringDropdown(String label, String value, List<String> items, void Function(String?) onChanged) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.green.shade50,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          items: items.map((item)=>DropdownMenuItem(value:item,child:Text(item))).toList(),
          onChanged: onChanged,
        ),
      ),
    ),
  );

  Widget _buildIntDropdown(String label, int value, List<DropdownMenuItem<int>> items, void Function(int?) onChanged) => Padding(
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
