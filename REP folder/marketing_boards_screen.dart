import 'package:flutter/material.dart';

class MarketingBoardsScreen extends StatelessWidget {
  const MarketingBoardsScreen({super.key});

  // 🔹 Board Data
  final List<Map<String, String>> boards = const [
    {
      'name': 'Chhattisgarh Mandi Board',
      'details': '''
The Chhattisgarh State Agricultural Marketing Board (Mandi Board) regulates agricultural marketing across the state. It ensures smooth operation of regulated markets, supports farmer welfare, and promotes transparent price mechanisms.

The board also promotes digital platforms like e-NAM, develops modern storage facilities, and conducts farmer training programs to improve marketing efficiency and profitability.
'''
    },
    {
      'name': 'Delhi Agricultural Marketing Board',
      'details': '''
The Delhi Agricultural Marketing Board manages and regulates all agricultural produce markets in the National Capital Region. It ensures fair trading, efficient market management, and modernization of facilities.

The board also promotes digital marketing systems, logistics improvements, and cooperative marketing for better farmer-to-buyer connections.
'''
    },
    {
      'name': 'Krishi Maratavahini (Karnataka)',
      'details': '''
Krishi Maratavahini is Karnataka’s innovative agricultural e-trading platform connecting farmers directly with buyers. It provides real-time market rates and ensures transparency in trading.

It integrates with e-NAM and supports farmers in achieving better prices through a digital and inclusive marketing system.
'''
    },
    {
      'name': 'Madhya Pradesh State Marketing Board',
      'details': '''
The Madhya Pradesh State Agricultural Marketing Board oversees market modernization, promotes transparency, and ensures fair price realization for farmers.

It also invests in warehouses, infrastructure projects, and digital systems to minimize post-harvest losses and improve logistics.
'''
    },
    {
      'name': 'Maharashtra State Agriculture Marketing Board',
      'details': '''
The Maharashtra State Agricultural Marketing Board (MSAMB) enhances agricultural markets, promotes exports, and ensures fair trading practices.

It supports farmer training, agribusiness development, and sustainable growth through modern market reforms and policies.
'''
    },
    {
      'name': 'Punjab State Marketing Board',
      'details': '''
The Punjab Mandi Board is one of India’s most efficient agricultural marketing systems. It ensures fair pricing and maintains robust market infrastructure.

It focuses on procurement, modernization, and sustainability in agricultural marketing and trade.
'''
    },
    {
      'name': 'Rajasthan State Marketing Board',
      'details': '''
The Rajasthan State Agricultural Marketing Board manages Krishi Upaj Mandis and provides transparent and fair trading systems.

It promotes rural infrastructure, digital platforms, and inclusive agricultural reforms for farmer welfare.
'''
    },
    {
      'name': 'Tamil Nadu Agricultural Marketing Board',
      'details': '''
The Tamil Nadu Agricultural Marketing Board facilitates agricultural marketing through regulated markets and promotes direct farmer-buyer linkages.

It supports e-NAM adoption, storage modernization, and value-added processing to boost farmer income.
'''
    },
    {
      'name': 'Gujarat State Agriculture Marketing Board',
      'details': '''
The Gujarat State Agricultural Marketing Board supervises APMCs and ensures transparent, efficient market functioning.

It plays a vital role in promoting direct marketing, agro-infrastructure, and export-oriented farming to strengthen the rural economy.
'''
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Marketing Boards'),
        backgroundColor: Colors.teal,
        centerTitle: true,
        elevation: 4,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: boards.length,
        itemBuilder: (context, index) {
          final board = boards[index];
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              color: Colors.teal.shade50,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 3,
              child: ListTile(
                leading: const Icon(Icons.apartment, color: Colors.teal, size: 30),
                title: Text(
                  board['name']!,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                ),
                trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BoardDetailScreen(
                        name: board['name']!,
                        details: board['details']!,
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

// 🔸 Board Detail Screen
class BoardDetailScreen extends StatelessWidget {
  final String name;
  final String details;

  const BoardDetailScreen({
    super.key,
    required this.name,
    required this.details,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: Colors.teal,
        elevation: 3,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Card(
            color: Colors.white,
            elevation: 4,
            shadowColor: Colors.teal.withOpacity(0.3),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                details,
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.6,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.justify,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
