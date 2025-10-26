import 'package:flutter/material.dart';

class HealthTip {
  final String tip;
  final IconData icon;
  final Color color;
  final String category;

  HealthTip({
    required this.tip,
    required this.icon,
    required this.color,
    required this.category,
  });
}

class TipsPage extends StatefulWidget {
  const TipsPage({super.key});

  @override
  State<TipsPage> createState() => _TipsPageState();
}

class _TipsPageState extends State<TipsPage> {
  final List<String> categories = ["All", "Heart", "Diabetes", "Cancer"];

  String selectedCategory = "All";

  final List<HealthTip> healthTips = [
    // General / All
    HealthTip(
      tip: "💧 Stay Hydrated: Drink 8 glasses of water daily.",
      icon: Icons.local_drink,
      color: Colors.blueAccent,
      category: "All",
    ),
    HealthTip(
      tip: "🏃 Physical Activity: Exercise at least 30 mins daily.",
      icon: Icons.directions_run,
      color: Colors.green,
      category: "All",
    ),
    HealthTip(
      tip: "😴 Sleep Well: Ensure 7–8 hours of quality sleep.",
      icon: Icons.bedtime,
      color: Colors.deepPurple,
      category: "All",
    ),
    HealthTip(
      tip: "🧘 Mindfulness: Practice meditation or relaxation daily.",
      icon: Icons.self_improvement,
      color: Colors.teal,
      category: "All",
    ),

    // Heart Health
    HealthTip(
      tip: "❤️ Maintain Heart Health: Avoid excess salt & trans fats.",
      icon: Icons.favorite,
      color: Colors.redAccent,
      category: "Heart",
    ),
    HealthTip(
      tip: "🥦 Eat Heart-Friendly Foods: Include fruits, vegetables, and whole grains.",
      icon: Icons.restaurant,
      color: Colors.redAccent,
      category: "Heart",
    ),
    HealthTip(
      tip: "🫀 Monitor Blood Pressure: Check regularly to prevent heart issues.",
      icon: Icons.monitor_heart,
      color: Colors.redAccent,
      category: "Heart",
    ),
    HealthTip(
      tip: "🚭 Avoid Smoking & Excess Alcohol: Reduces cardiovascular risks.",
      icon: Icons.smoke_free,
      color: Colors.redAccent,
      category: "Heart",
    ),
    HealthTip(
      tip: "⚡ Reduce Stress: Engage in yoga, deep breathing or hobbies.",
      icon: Icons.spa,
      color: Colors.redAccent,
      category: "Heart",
    ),

    // Diabetes
    HealthTip(
      tip: "💊 Control Blood Sugar: Monitor diet & sugar intake.",
      icon: Icons.bloodtype,
      color: Colors.orangeAccent,
      category: "Diabetes",
    ),
    HealthTip(
      tip: "🥗 Eat Low Glycemic Foods: Opt for whole grains & fiber-rich foods.",
      icon: Icons.restaurant_menu,
      color: Colors.orangeAccent,
      category: "Diabetes",
    ),
    HealthTip(
      tip: "⚖️ Maintain Healthy Weight: Reduces risk of type 2 diabetes.",
      icon: Icons.monitor_weight,
      color: Colors.orangeAccent,
      category: "Diabetes",
    ),
    HealthTip(
      tip: "🏃 Exercise Regularly: Helps control blood sugar levels.",
      icon: Icons.directions_run,
      color: Colors.orangeAccent,
      category: "Diabetes",
    ),
    HealthTip(
      tip: "🩸 Regular Checkups: Monitor HbA1c and blood sugar levels.",
      icon: Icons.medical_services,
      color: Colors.orangeAccent,
      category: "Diabetes",
    ),

    // Breast Cancer
    HealthTip(
      tip: "🎗️ Cancer Prevention: Regular screenings & mammograms.",
      icon: Icons.health_and_safety,
      color: Colors.purple,
      category: "Cancer",
    ),
    HealthTip(
      tip: "🥦 Eat Antioxidant-Rich Foods: Fruits, vegetables, and nuts.",
      icon: Icons.restaurant,
      color: Colors.purple,
      category: "Cancer",
    ),
    HealthTip(
      tip: "🏋️ Stay Active: Exercise reduces cancer risk.",
      icon: Icons.fitness_center,
      color: Colors.purple,
      category: "Cancer",
    ),
    HealthTip(
      tip: "🚭 Avoid Smoking & Alcohol: Lowers cancer risk.",
      icon: Icons.smoke_free,
      color: Colors.purple,
      category: "Cancer",
    ),
    HealthTip(
      tip: "🩺 Self-Exams & Awareness: Monthly breast self-exam is crucial.",
      icon: Icons.medical_services,
      color: Colors.purple,
      category: "Cancer",
    ),


  ];

  @override
  Widget build(BuildContext context) {
    final filteredTips = selectedCategory == "All"
        ? healthTips
        : healthTips.where((tip) => tip.category == selectedCategory).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text(""),
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            const Text(
              "💡 Daily Tips for a Healthy Life",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Follow these ML-driven recommendations to reduce disease risks.",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 16),

            // Category selector
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final isSelected = selectedCategory == category;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 12),
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.teal : Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: isSelected
                            ? [
                          BoxShadow(
                            color: Colors.teal.withOpacity(0.3),
                            blurRadius: 6,
                            offset: const Offset(2, 3),
                          )
                        ]
                            : [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            blurRadius: 6,
                            offset: const Offset(1, 2),
                          )
                        ],
                      ),
                      child: Center(
                        child: Text(
                          category,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black87,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // Tips list
            Expanded(
              child: ListView.builder(
                itemCount: filteredTips.length,
                itemBuilder: (context, index) {
                  final tip = filteredTips[index];
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.15),
                          blurRadius: 8,
                          offset: const Offset(2, 4),
                        ),
                      ],
                    ),
                    child: ExpansionTile(
                      leading: CircleAvatar(
                        backgroundColor: tip.color.withOpacity(0.2),
                        child: Icon(tip.icon, color: tip.color),
                      ),
                      title: Text(
                        tip.tip,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            "🔹 ${tip.tip}\n\nFollowing this tip can help reduce the risk of chronic diseases and improve your overall health.",
                            style: const TextStyle(fontSize: 14, color: Colors.black54),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
