import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class FoodOutlookDetail extends StatelessWidget {
  final String cropName;
  final Color color;

  const FoodOutlookDetail({
    super.key,
    required this.cropName,
    required this.color,
  });

  // 📊 Mock chart data
  List<FlSpot> _getMockData() {
    switch (cropName) {
      case "Wheat":
        return [FlSpot(1, 2), FlSpot(2, 2.5), FlSpot(3, 3.1), FlSpot(4, 3.8)];
      case "Vegetables":
        return [FlSpot(1, 1.5), FlSpot(2, 2.2), FlSpot(3, 2.8), FlSpot(4, 3.0)];
      case "Pulses":
        return [FlSpot(1, 1.8), FlSpot(2, 2.0), FlSpot(3, 2.6), FlSpot(4, 3.3)];
      default:
        return [FlSpot(1, 1), FlSpot(2, 2)];
    }
  }

  String _getMarketInsight() {
    switch (cropName) {
      case "Wheat":
        return "Wheat prices are expected to remain stable due to strong domestic stocks and government procurement support.";
      case "Vegetables":
        return "Vegetable prices show seasonal variations with a rise expected during festive months due to high demand.";
      case "Pulses":
        return "Pulses are facing supply shortages, likely leading to a price increase in the coming months.";
      default:
        return "General market trends indicate gradual growth in demand.";
    }
  }

  String _getRecommendation() {
    switch (cropName) {
      case "Wheat":
        return "Ensure timely sowing using certified seeds and follow moisture management for optimal yield.";
      case "Vegetables":
        return "Adopt crop diversification and implement organic pest management for better returns.";
      case "Pulses":
        return "Use water-efficient irrigation and practice crop rotation to maintain soil fertility.";
      default:
        return "Adopt sustainable farming practices for stable production.";
    }
  }

  IconData _getCropIcon() {
    switch (cropName) {
      case "Wheat":
        return Icons.grass;
      case "Vegetables":
        return Icons.eco;
      case "Pulses":
        return Icons.spa;
      default:
        return Icons.agriculture;
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = _getMockData();

    return Scaffold(
      appBar: AppBar(
        title: Text("$cropName Outlook"),
        backgroundColor: color,
        centerTitle: true,
        elevation: 3,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🌾 Crop Header
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: color.withOpacity(0.2),
                    child: Icon(_getCropIcon(), color: color, size: 45),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    cropName,
                    style: TextStyle(
                      color: color,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Agricultural Outlook 2025",
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),

            // 📈 Line Chart Section
            Text(
              "Production Trend (2021–2025)",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 220,
              child: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: true),
                  titlesData: FlTitlesData(
                    leftTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: true),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          switch (value.toInt()) {
                            case 1:
                              return const Text('2021');
                            case 2:
                              return const Text('2022');
                            case 3:
                              return const Text('2023');
                            case 4:
                              return const Text('2024');
                            default:
                              return const Text('');
                          }
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: true),
                  lineBarsData: [
                    LineChartBarData(
                      isCurved: true,
                      color: color,
                      barWidth: 4,
                      spots: data,
                      belowBarData: BarAreaData(
                        show: true,
                        color: color.withOpacity(0.25),
                      ),
                      dotData: const FlDotData(show: true),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            // 💹 Market Insights
            Text(
              "Market Insights",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _getMarketInsight(),
              style: const TextStyle(fontSize: 15, height: 1.5),
            ),

            const SizedBox(height: 25),

            // 💡 Recommendation Box
            Text(
              "Recommendation",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withOpacity(0.08),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: color.withOpacity(0.4)),
              ),
              child: Row(
                children: [
                  Icon(Icons.lightbulb_rounded, color: color, size: 28),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      _getRecommendation(),
                      style: const TextStyle(fontSize: 15, height: 1.4),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // 🔙 Back Button
            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                label: const Text(
                  "Back to Overview",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
