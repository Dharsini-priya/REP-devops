import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AgroNewsScreen extends StatefulWidget {
  const AgroNewsScreen({super.key});

  @override
  State<AgroNewsScreen> createState() => _AgroNewsScreenState();
}

class _AgroNewsScreenState extends State<AgroNewsScreen> {
  String _selectedCategory = '';
  late String _todayDate;

  @override
  void initState() {
    super.initState();
    _todayDate = DateFormat('d MMM yyyy, h:mm a').format(DateTime.now());
  }

  // 📰 Simulated Daily Updated News
  final Map<String, List<Map<String, String>>> _newsData = {
    'Fertilizers': [
      {
        'title': 'New Subsidy on Organic Fertilizer Announced',
        'content':
        'Government has launched a new scheme offering 40% subsidy on organic fertilizers to promote eco-friendly agriculture.'
      },
      {
        'title': 'Nutrient-Rich Compost in Local Markets',
        'content':
        'New compost blend improves soil fertility and moisture retention — available in agri service centers from today.'
      },
    ],
    'Pest Alert': [
      {
        'title': 'Pest Outbreak in Groundnut Fields',
        'content':
        'Aphid pest attacks noticed in groundnut fields of western districts. Experts recommend neem oil spraying immediately.'
      },
      {
        'title': 'Rice Stem Borer Warning',
        'content':
        'Farmers in delta regions are advised to inspect paddy crops for stem borer symptoms after recent rains.'
      },
    ],
    'Organic': [
      {
        'title': 'Organic Certification Drive Begins',
        'content':
        'The agriculture department has started a district-level certification drive for organic farms. Register before 15 Nov.'
      },
      {
        'title': 'Organic Manure Demand Rises',
        'content':
        'With declining rainfall, more farmers are turning to organic manure for better soil health and yield recovery.'
      },
    ],
    'Crop Updates': [
      {
        'title': 'Cotton Harvest Peaks Across Southern Districts',
        'content':
        'Cotton harvesting activity is in full swing this week. Farmers report high yield due to favorable weather conditions.'
      },
      {
        'title': 'Ragi Cultivation Expands by 20%',
        'content':
        'The area under ragi cultivation has expanded in rainfed regions due to low water requirements and market demand.'
      },
    ],
    'Market': [
      {
        'title': 'Tomato Prices Surge After Heavy Rain',
        'content':
        'Due to reduced supply from southern districts, tomato prices have increased by 30% in major markets today.'
      },
      {
        'title': 'Turmeric Export Demand Rises',
        'content':
        'International demand for Indian turmeric has gone up, benefiting farmers in Erode and Salem regions.'
      },
    ],
    'Technology': [
      {
        'title': 'Smart Irrigation System Launched',
        'content':
        'A new IoT-based irrigation controller helps farmers automate watering schedules based on soil moisture levels.'
      },
      {
        'title': 'Mobile App for Agri Weather Forecasts',
        'content':
        'Farmers can now get district-level weather forecasts via the new “AgriMitra” mobile app available on Play Store.'
      },
    ],
  };

  // 🔁 Simulate refresh (new day’s data)
  Future<void> _refreshNews() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _todayDate = DateFormat('d MMM yyyy, h:mm a').format(DateTime.now());
    });
  }

  @override
  Widget build(BuildContext context) {
    final selectedNews = _newsData[_selectedCategory] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('🌾 Agro News'),
        backgroundColor: Colors.green.shade700,
      ),
      backgroundColor: const Color(0xFFF2F7F1),
      body: RefreshIndicator(
        onRefresh: _refreshNews,
        color: Colors.green,
        child: Column(
          children: [
            const SizedBox(height: 10),
            // 🟢 Category Chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: _newsData.keys.map((category) {
                  final isSelected = _selectedCategory == category;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(
                        category,
                        style: TextStyle(
                          color:
                          isSelected ? Colors.white : Colors.green.shade900,
                          fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                      selected: isSelected,
                      selectedColor: Colors.green.shade700,
                      backgroundColor: Colors.white,
                      onSelected: (selected) {
                        setState(() {
                          _selectedCategory = selected ? category : '';
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 10),

            // 📰 News Section
            Expanded(
              child: selectedNews.isEmpty
                  ? const Center(
                child: Text(
                  'Select a category to view today’s latest news',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              )
                  : ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: selectedNews.length,
                itemBuilder: (context, index) {
                  final news = selectedNews[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 3,
                    child: ListTile(
                      title: Text(
                        news['title']!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              news['content']!,
                              style: const TextStyle(height: 1.4),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '🕒 Updated: $_todayDate',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey.shade700,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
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
