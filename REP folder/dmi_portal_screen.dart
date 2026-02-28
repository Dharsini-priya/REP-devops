import 'package:flutter/material.dart';

class DmiPortalScreen extends StatelessWidget {
  const DmiPortalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          "DMI Portal",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.green.shade700,
        centerTitle: true,
        elevation: 3,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🟩 Header description
            Text(
              "Welcome to the Directorate of Marketing & Inspection (DMI) Portal.\n\n"
                  "Explore AGMARK standards, storage practices, government schemes, and real-time market data to help farmers make informed decisions.",
              style: TextStyle(
                color: Colors.green.shade900,
                fontSize: 16,
                height: 1.5,
              ),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 20),

            // 📦 Section Cards
            buildSectionCard(
              context,
              title: "🌾 AGMARK Standards",
              color: Colors.green.shade50,
              shortDesc:
              "Ensuring the quality and grading of agricultural products.",
              page: const AgmarkStandardsPage(),
            ),
            const SizedBox(height: 18),

            buildSectionCard(
              context,
              title: "📦 Marketing & Storage Tips",
              color: Colors.orange.shade50,
              shortDesc:
              "Best practices for storing and marketing agricultural produce.",
              page: const MarketingTipsPage(),
            ),
            const SizedBox(height: 18),

            buildSectionCard(
              context,
              title: "👨‍🌾 Farmer Support Schemes",
              color: Colors.yellow.shade50,
              shortDesc:
              "Government initiatives and schemes for farmer welfare.",
              page: const FarmerSchemesPage(),
            ),
            const SizedBox(height: 18),

            buildSectionCard(
              context,
              title: "📊 Market Information",
              color: Colors.blue.shade50,
              shortDesc:
              "Get real-time updates and insights on market trends and prices.",
              page: const MarketInfoPage(),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Reusable Card Builder
  Widget buildSectionCard(
      BuildContext context, {
        required String title,
        required String shortDesc,
        required Color color,
        required Widget page,
      }) {
    return Card(
      color: color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      shadowColor: Colors.black26,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              shortDesc,
              style: const TextStyle(fontSize: 15.5, height: 1.5),
            ),
            const SizedBox(height: 14),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => page),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  foregroundColor: Colors.white,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
                label: const Text(
                  "View Details",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//
// 📘 SUBPAGES BELOW
//

class AgmarkStandardsPage extends StatelessWidget {
  const AgmarkStandardsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _buildDetailPage(
      context,
      title: "🌾 AGMARK Standards",
      description:
      "AGMARK ensures the quality and grading of agricultural products such as cereals, pulses, oilseeds, and spices.\n\n"
          "Grades are classified as:\n"
          "• Grade I – Best Quality\n"
          "• Grade II – Good Quality\n"
          "• Grade III – Fair Quality\n\n"
          "It promotes consumer confidence and helps farmers receive fair prices for their produce.",
    );
  }
}

class MarketingTipsPage extends StatelessWidget {
  const MarketingTipsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _buildDetailPage(
      context,
      title: "📦 Marketing & Storage Tips",
      description:
      "Proper storage and marketing practices help prevent post-harvest losses:\n\n"
          "✅ Store produce in clean, dry, and pest-free spaces.\n"
          "✅ Use moisture-proof bags for grains and pulses.\n"
          "✅ Maintain adequate ventilation in warehouses.\n"
          "✅ Avoid direct sunlight exposure.\n"
          "✅ Use cold storage for perishable goods like fruits and vegetables.",
    );
  }
}

class FarmerSchemesPage extends StatelessWidget {
  const FarmerSchemesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _buildDetailPage(
      context,
      title: "👨‍🌾 Farmer Support Schemes",
      description:
      "The Government of India provides various schemes for farmers:\n\n"
          "🌿 **PM-KISAN:** Direct income support of ₹6000 per year.\n"
          "🌱 **Soil Health Card:** Provides detailed soil nutrient status.\n"
          "🏪 **eNAM:** Online trading platform for agricultural commodities.\n"
          "💳 **Kisan Credit Card (KCC):** Easy access to low-interest loans.\n\n"
          "These initiatives enhance productivity and improve farmers’ income security.",
    );
  }
}

class MarketInfoPage extends StatelessWidget {
  const MarketInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _buildDetailPage(
      context,
      title: "📊 Market Information",
      description:
      "Market information helps farmers make informed selling decisions:\n\n"
          "📈 Prices fluctuate based on supply, demand, and season.\n"
          "🏪 Local APMCs and AGMARKNET provide real-time data.\n"
          "🌾 Farmers can plan crop sales efficiently and avoid exploitation.\n\n"
          "Stay updated for better profits and sustainable marketing practices.",
    );
  }
}

//
// 🪶 Common Detail Page Builder
//
Widget _buildDetailPage(
    BuildContext context, {
      required String title,
      required String description,
    }) {
  return Scaffold(
    appBar: AppBar(
      title: Text(title),
      backgroundColor: Colors.green.shade700,
    ),
    body: Padding(
      padding: const EdgeInsets.all(16),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 3,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            description,
            style: const TextStyle(fontSize: 16, height: 1.6),
          ),
        ),
      ),
    ),
  );
}
