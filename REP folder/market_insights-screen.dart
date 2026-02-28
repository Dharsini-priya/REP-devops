import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class MarketInsightsScreen extends StatefulWidget {
  const MarketInsightsScreen({super.key});

  @override
  State<MarketInsightsScreen> createState() => _MarketInsightsScreenState();
}

class _MarketInsightsScreenState extends State<MarketInsightsScreen> {
  final List<String> _states = [
    "Tamil Nadu",
    "Kerala",
    "Karnataka",
    "Andhra Pradesh",
    "Telangana"
  ];

  String? _selectedState;
  List<dynamic> _insights = [];
  bool _isLoading = false;
  String? _error;

  // 🌾 Expanded Local Insights
  final Map<String, List<Map<String, dynamic>>> _localInsights = {
    "Tamil Nadu": [
      {"crop": "Paddy", "price": 22.80, "market": "Thanjavur", "trend": "Stable"},
      {"crop": "Banana", "price": 18.50, "market": "Tiruchirapalli", "trend": "Rising"},
      {"crop": "Coconut", "price": 95.00, "market": "Coimbatore", "trend": "Falling"},
      {"crop": "Groundnut", "price": 72.00, "market": "Madurai", "trend": "Stable"},
      {"crop": "Sugarcane", "price": 34.00, "market": "Vellore", "trend": "Rising"},
      {"crop": "Turmeric", "price": 78.00, "market": "Erode", "trend": "Rising"},
    ],
    "Kerala": [
      {"crop": "Coconut", "price": 96.00, "market": "Thrissur", "trend": "Stable"},
      {"crop": "Pepper", "price": 690.00, "market": "Idukki", "trend": "Rising"},
      {"crop": "Rubber", "price": 1.65, "market": "Kottayam", "trend": "Falling"},
      {"crop": "Banana", "price": 21.00, "market": "Kollam", "trend": "Stable"},
      {"crop": "Nutmeg", "price": 620.00, "market": "Ernakulam", "trend": "Rising"},
    ],
    "Karnataka": [
      {"crop": "Ragi", "price": 29.50, "market": "Mandya", "trend": "Stable"},
      {"crop": "Arecanut", "price": 425.00, "market": "Shimoga", "trend": "Rising"},
      {"crop": "Tur", "price": 83.00, "market": "Kalaburagi", "trend": "Stable"},
      {"crop": "Onion", "price": 18.00, "market": "Chikkamagaluru", "trend": "Falling"},
      {"crop": "Tomato", "price": 12.00, "market": "Kolar", "trend": "Rising"},
      {"crop": "Coffee", "price": 1550.00, "market": "Coorg", "trend": "Stable"},
    ],
    "Andhra Pradesh": [
      {"crop": "Chillies", "price": 97.00, "market": "Guntur", "trend": "Rising"},
      {"crop": "Cotton", "price": 65.50, "market": "Anantapur", "trend": "Stable"},
      {"crop": "Paddy", "price": 22.00, "market": "Nellore", "trend": "Stable"},
      {"crop": "Mango", "price": 65.00, "market": "Vijayawada", "trend": "Rising"},
      {"crop": "Groundnut", "price": 72.00, "market": "Chittoor", "trend": "Falling"},
    ],
    "Telangana": [
      {"crop": "Maize", "price": 21.00, "market": "Warangal", "trend": "Falling"},
      {"crop": "Turmeric", "price": 74.00, "market": "Nizamabad", "trend": "Rising"},
      {"crop": "Cotton", "price": 67.00, "market": "Karimnagar", "trend": "Stable"},
      {"crop": "Soybean", "price": 46.00, "market": "Adilabad", "trend": "Stable"},
      {"crop": "Pigeon Pea", "price": 85.00, "market": "Khammam", "trend": "Rising"},
    ],
  };

  Future<void> fetchInsights(String state) async {
    setState(() {
      _isLoading = true;
      _error = null;
      _insights = [];
    });

    try {
      final uri = Uri.parse("http://10.188.179.217:3000/api/insights?state=${Uri.encodeComponent(state)}");
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data.isNotEmpty) {
          setState(() => _insights = data);
        } else {
          setState(() => _insights = _localInsights[state] ?? []);
        }
      } else {
        setState(() => _insights = _localInsights[state] ?? []);
      }
    } catch (e) {
      setState(() {
        _insights = _localInsights[state] ?? [];
        _error = null;
      });
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Color _getTrendColor(String trend) {
    switch (trend) {
      case 'Rising':
        return Colors.green;
      case 'Falling':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8F3),
      appBar: AppBar(
        title: const Text("🌾 Market Insights"),
        backgroundColor: Colors.green.shade700,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: _selectedState,
              decoration: InputDecoration(
                labelText: "Select State",
                labelStyle: TextStyle(color: Colors.green.shade800),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              items: _states
                  .map((state) => DropdownMenuItem(
                value: state,
                child: Text(state),
              ))
                  .toList(),
              onChanged: (value) {
                setState(() => _selectedState = value);
                if (value != null) fetchInsights(value);
              },
            ),
            const SizedBox(height: 16),

            if (_isLoading)
              const Center(child: CircularProgressIndicator())
            else if (_error != null)
              Text(_error!, style: const TextStyle(color: Colors.red, fontSize: 16))
            else if (_insights.isEmpty)
                const Text("No insights to display yet.", style: TextStyle(fontSize: 16, color: Colors.grey))
              else
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 8, offset: const Offset(0, 4))
                      ],
                    ),
                    child: SingleChildScrollView(
                      child: DataTable(
                        columnSpacing: 24,
                        headingRowColor: MaterialStateColor.resolveWith((states) => Colors.green.shade100),
                        border: TableBorder.symmetric(
                          inside: BorderSide(color: Colors.green.shade100),
                          outside: BorderSide(color: Colors.green.shade200),
                        ),
                        columns: const [
                          DataColumn(label: Text("Crop", style: TextStyle(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text("Price(₹/kg)", style: TextStyle(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text("Market", style: TextStyle(fontWeight: FontWeight.bold))),
                          DataColumn(label: Text("Trend", style: TextStyle(fontWeight: FontWeight.bold))),
                        ],
                        rows: _insights.map((item) {
                          return DataRow(cells: [
                            DataCell(Text(item['crop'].toString())),
                            DataCell(Text(item['price'].toString())),
                            DataCell(Text(item['market'].toString())),
                            DataCell(
                              Row(
                                children: [
                                  Icon(
                                    item['trend'] == "Rising"
                                        ? Icons.arrow_upward
                                        : item['trend'] == "Falling"
                                        ? Icons.arrow_downward
                                        : Icons.horizontal_rule,
                                    color: _getTrendColor(item['trend']),
                                    size: 18,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(item['trend'], style: TextStyle(color: _getTrendColor(item['trend']))),
                                ],
                              ),
                            ),
                          ]);
                        }).toList(),
                      ),
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
