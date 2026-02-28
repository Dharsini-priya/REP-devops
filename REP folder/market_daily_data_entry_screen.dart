import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class DailyDataEntryScreen extends StatefulWidget {
  const DailyDataEntryScreen({super.key});

  @override
  State<DailyDataEntryScreen> createState() => _DailyDataEntryScreenState();
}

class _DailyDataEntryScreenState extends State<DailyDataEntryScreen> {
  List<dynamic> allMarketData = [];
  List<dynamic> filteredData = [];

  String? selectedState;
  String? selectedDistrict;
  String? selectedMarket;

  List<String> states = [];
  List<String> districts = [];
  List<String> markets = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchMarketData();
  }

  // Fetch all data from server
  Future<void> fetchMarketData() async {
    try {
      final response = await http.get(Uri.parse("http://10.188.179.217:3000/getMarketPrices"));

      if (response.statusCode == 200) {
        allMarketData = json.decode(response.body);

        // Extract unique states
        states = allMarketData.map((item) => item['state'].toString()).toSet().toList();

        filteredData = allMarketData;

        setState(() => isLoading = false);
      } else {
        throw Exception("Failed to load market prices");
      }
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error fetching data: $e")),
      );
    }
  }

  void updateDistricts() {
    districts = allMarketData
        .where((item) => item['state'] == selectedState)
        .map((item) => item['district'].toString())
        .toSet()
        .toList();
    selectedDistrict = null;
    selectedMarket = null;
    markets = [];
    filterTableData();
  }

  void updateMarkets() {
    markets = allMarketData
        .where((item) => item['district'] == selectedDistrict)
        .map((item) => item['market'].toString())
        .toSet()
        .toList();
    selectedMarket = null;
    filterTableData();
  }

  void filterTableData() {
    setState(() {
      filteredData = allMarketData.where((item) {
        final matchState = selectedState == null || item['state'] == selectedState;
        final matchDistrict = selectedDistrict == null || item['district'] == selectedDistrict;
        final matchMarket = selectedMarket == null || item['market'] == selectedMarket;
        return matchState && matchDistrict && matchMarket;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🛒 Daily Market Prices"),
        backgroundColor: Colors.green[700],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          // ---------- DROPDOWNS SECTION ----------
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(labelText: "Select State"),
                  value: selectedState,
                  items: states.map((state) => DropdownMenuItem(value: state, child: Text(state))).toList(),
                  onChanged: (value) {
                    setState(() => selectedState = value);
                    updateDistricts();
                  },
                ),
                const SizedBox(height: 10),

                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(labelText: "Select District"),
                  value: selectedDistrict,
                  items: districts.map((dist) => DropdownMenuItem(value: dist, child: Text(dist))).toList(),
                  onChanged: (value) {
                    setState(() => selectedDistrict = value);
                    updateMarkets();
                  },
                ),
                const SizedBox(height: 10),

                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(labelText: "Select Market"),
                  value: selectedMarket,
                  items: markets.map((mar) => DropdownMenuItem(value: mar, child: Text(mar))).toList(),
                  onChanged: (value) {
                    setState(() => selectedMarket = value);
                    filterTableData();
                  },
                ),
              ],
            ),
          ),

          const Divider(),

          // ---------- TABLE SECTION ----------
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                border: TableBorder.all(color: Colors.green.shade300),
                headingRowColor: WidgetStateProperty.all(Colors.green.shade100),
                columns: const [
                  DataColumn(label: Text("State", style: TextStyle(fontWeight: FontWeight.bold))),
                  DataColumn(label: Text("District", style: TextStyle(fontWeight: FontWeight.bold))),
                  DataColumn(label: Text("Market", style: TextStyle(fontWeight: FontWeight.bold))),
                  DataColumn(label: Text("Vegetable", style: TextStyle(fontWeight: FontWeight.bold))),
                  DataColumn(label: Text("Price (₹)", style: TextStyle(fontWeight: FontWeight.bold))),
                  DataColumn(label: Text("Date", style: TextStyle(fontWeight: FontWeight.bold))),
                ],
                rows: filteredData.map((item) {
                  return DataRow(
                    cells: [
                      DataCell(Text(item['state'] ?? 'N/A')),
                      DataCell(Text(item['district'] ?? 'N/A')),
                      DataCell(Text(item['market'] ?? 'N/A')),
                      DataCell(Text(item['vegetable'] ?? 'N/A')),
                      DataCell(Text(item['price'].toString())),
                      DataCell(Text(
                        item['date'] != null
                            ? DateTime.parse(item['date']).toLocal().toString().split(' ')[0]
                            : "—",
                      )),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green[700],
        onPressed: fetchMarketData,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}