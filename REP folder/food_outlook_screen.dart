import 'package:flutter/material.dart';
import 'food_outlook_detail.dart';

class FoodOutlookScreen extends StatefulWidget {
  const FoodOutlookScreen({super.key});

  @override
  State<FoodOutlookScreen> createState() => _FoodOutlookScreenState();
}

class _FoodOutlookScreenState extends State<FoodOutlookScreen> {
  final List<Map<String, dynamic>> crops = [
    {
      "name": "Wheat",
      "icon": Icons.grass,
      "desc": "Stable demand with moderate price growth expected.",
      "color": Colors.orangeAccent,
    },
    {
      "name": "Vegetables",
      "icon": Icons.eco,
      "desc": "Seasonal surge due to increased urban consumption.",
      "color": Colors.green,
    },
    {
      "name": "Pulses",
      "icon": Icons.spa,
      "desc": "High market demand due to lower supply trends.",
      "color": Colors.teal,
    },
  ];

  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    final filteredCrops = crops
        .where((crop) =>
        crop["name"].toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Food Outlook",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green.shade700,
        centerTitle: true,
        elevation: 4,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🔍 Search Box
            TextField(
              decoration: InputDecoration(
                hintText: "Search crop (e.g., Wheat, Vegetables, Pulses)",
                prefixIcon: const Icon(Icons.search, color: Colors.green),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(color: Colors.green, width: 2),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onChanged: (value) => setState(() => searchQuery = value),
            ),
            const SizedBox(height: 20),

            // 🪴 Cards Section
            Expanded(
              child: filteredCrops.isEmpty
                  ? const Center(
                child: Text(
                  "No crops found!",
                  style: TextStyle(
                      color: Colors.grey,
                      fontSize: 18,
                      fontWeight: FontWeight.w500),
                ),
              )
                  : ListView.builder(
                itemCount: filteredCrops.length,
                itemBuilder: (context, index) {
                  final crop = filteredCrops[index];
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => FoodOutlookDetail(
                              cropName: crop["name"],
                              color: crop["color"],
                            ),
                          ),
                        );
                      },
                      child: Card(
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                crop["color"].withOpacity(0.9),
                                crop["color"].withOpacity(0.7),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: Colors.white,
                                radius: 30,
                                child: Icon(
                                  crop["icon"],
                                  size: 35,
                                  color: crop["color"],
                                ),
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      crop["name"],
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      crop["desc"],
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(
                                Icons.arrow_forward_ios,
                                color: Colors.white,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ),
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
