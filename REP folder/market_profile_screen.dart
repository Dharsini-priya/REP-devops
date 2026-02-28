import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';


class MarketProfileScreen extends StatefulWidget {
  const MarketProfileScreen({super.key});

  @override
  State<MarketProfileScreen> createState() => _MarketProfileScreenState();
}

class _MarketProfileScreenState extends State<MarketProfileScreen> {
  final List<String> states = ["Tamil Nadu"];

  final Map<String, List<String>> districts = {
    "Tamil Nadu": ["Coimbatore", "Erode", "Salem"],
  };

  final Map<String, List<String>> markets = {
    "Coimbatore": ["Uzhavan Market", "Mettupalayam Market"],
    "Erode": ["Gobichettipalayam Market"],
    "Salem": ["Salem Central Market"],
  };

  String? selectedState;
  String? selectedDistrict;
  String? selectedMarket;

  Map<String, dynamic> marketInfo = {};

  void _call(String number) async {
    final Uri uri = Uri(scheme: "tel", path: number);
    await launchUrl(uri);
  }

  void _whatsapp(String number) async {
    final Uri uri = Uri.parse("https://wa.me/${number.replaceAll(" ", "")}");
    await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Market Profile"),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          DropdownButton<String>(
            value: selectedState,
            hint: const Text("Select State"),
            isExpanded: true,
            items: states.map((state) => DropdownMenuItem(
              value: state,
              child: Text(state),
            )).toList(),
            onChanged: (value) {
              setState(() {
                selectedState = value;
                selectedDistrict = null;
                selectedMarket = null;
              });
            },
          ),

          const SizedBox(height: 10),

          DropdownButton<String>(
            value: selectedDistrict,
            hint: const Text("Select District"),
            isExpanded: true,
            items: selectedState == null
                ? []
                : districts[selectedState]!.map((district) =>
                DropdownMenuItem(
                  value: district,
                  child: Text(district),
                )).toList(),
            onChanged: (value) {
              setState(() {
                selectedDistrict = value;
                selectedMarket = null;
              });
            },
          ),

          const SizedBox(height: 10),

          DropdownButton<String>(
            value: selectedMarket,
            hint: const Text("Select Market"),
            isExpanded: true,
            items: selectedDistrict == null
                ? []
                : markets[selectedDistrict]!.map((market) =>
                DropdownMenuItem(
                  value: market,
                  child: Text(market),
                )).toList(),
            onChanged: (value) {
              setState(() {
                selectedMarket = value!;

                final Map<String, dynamic> allMarketData = {
                  "Uzhavan Market": {
                    "marketType": "Wholesale Farmers Market",
                    "timings": "6:00 AM - 8:00 PM",
                    "officerName": "Mr. Arjun",
                    "contact": "+91 94455 12345",
                    "email": "arjun.uzhavan@gov.in",
                    "lat": 11.0168,
                    "lng": 76.9558,
                    "priceHighlights": [
                      {"item": "Tomato", "price": 34, "trend": "up"},
                      {"item": "Onion", "price": 25, "trend": "down"},
                      {"item": "Carrot", "price": 42, "trend": "equal"},
                    ],
                    "images": [
                      "https://previews.123rf.com/images/ewastudio/ewastudio1702/ewastudio170200662/73044956-farmers-market-vegetable-market-fresh-vegetables.jpg",
                      "https://media.gettyimages.com/id/183255683/photo/indian-marketplace-showing-different-kinds-of-vegetables.jpg?s=1024x1024&w=gi&k=20&c=o3tO4cZPCkfguqjSQHePptatqW_byA1QBiP86e7vTv0=",
                      "https://www.agrifarming.in/wp-content/uploads/2021/09/3-18.jpg"
                    ]
                  },

                  "Mettupalayam Market": {
                    "marketType": "Daily Vegetable Market",
                    "timings": "5:30 AM - 7:00 PM",
                    "officerName": "Mrs. Kaviya",
                    "contact": "+91 98760 87654",
                    "email": "kaviya.mtp@gov.in",
                    "lat": 11.3067,
                    "lng": 76.9382,
                    "priceHighlights": [
                      {"item": "Potato", "price": 29, "trend": "equal"},
                      {"item": "Cabbage", "price": 20, "trend": "up"},
                      {"item": "Brinjal", "price": 36, "trend": "down"},
                    ],
                    "images": [
                      "https://previews.123rf.com/images/ewastudio/ewastudio1702/ewastudio170200662/73044956-farmers-market-vegetable-market-fresh-vegetables.jpg",
                      "https://media.gettyimages.com/id/183255683/photo/indian-marketplace-showing-different-kinds-of-vegetables.jpg?s=1024x1024&w=gi&k=20&c=o3tO4cZPCkfguqjSQHePptatqW_byA1QBiP86e7vTv0=",
                      "https://www.agrifarming.in/wp-content/uploads/2021/09/3-18.jpg"
                    ]
                  },

                  "Gobichettipalayam Market": {
                    "marketType": "Weekly Market",
                    "timings": "7:00 AM - 1:00 PM",
                    "officerName": "Mr. Nirmal",
                    "contact": "+91 91234 56789",
                    "email": "nirmal.gobichetti@gov.in",
                    "lat": 11.4554,
                    "lng": 77.4426,
                    "priceHighlights": [
                      {"item": "Banana", "price": 48, "trend": "up"},
                      {"item": "Sugarcane", "price": 52, "trend": "down"},
                      {"item": "Papaya", "price": 38, "trend": "equal"},
                    ],
                    "images": [
                      "https://previews.123rf.com/images/ewastudio/ewastudio1702/ewastudio170200662/73044956-farmers-market-vegetable-market-fresh-vegetables.jpg",
                      "https://media.gettyimages.com/id/183255683/photo/indian-marketplace-showing-different-kinds-of-vegetables.jpg?s=1024x1024&w=gi&k=20&c=o3tO4cZPCkfguqjSQHePptatqW_byA1QBiP86e7vTv0=",
                      "https://www.agrifarming.in/wp-content/uploads/2021/09/3-18.jpg"
                    ]
                  },

                  "Salem Central Market": {
                    "marketType": "Urban Mega Market",
                    "timings": "6:00 AM - 9:30 PM",
                    "officerName": "Mr. Dinesh",
                    "contact": "+91 90030 22211",
                    "email": "dinesh.salem@gov.in",
                    "lat": 11.6643,
                    "lng": 78.1460,
                    "priceHighlights": [
                      {"item": "Drumstick", "price": 60, "trend": "up"},
                      {"item": "Ladies Finger", "price": 32, "trend": "equal"},
                      {"item": "Tomato", "price": 40, "trend": "down"},
                    ],
                    "images": [
                      "https://previews.123rf.com/images/ewastudio/ewastudio1702/ewastudio170200662/73044956-farmers-market-vegetable-market-fresh-vegetables.jpg",
                      "https://media.gettyimages.com/id/183255683/photo/indian-marketplace-showing-different-kinds-of-vegetables.jpg?s=1024x1024&w=gi&k=20&c=o3tO4cZPCkfguqjSQHePptatqW_byA1QBiP86e7vTv0=",
                      "https://www.agrifarming.in/wp-content/uploads/2021/09/3-18.jpg"
                    ]
                  },
                };


                marketInfo = {
                  "marketName": selectedMarket,
                  "state": selectedState,
                  "district": selectedDistrict,
                  ...allMarketData[selectedMarket]!,
                };
              });
            },
          ),

          const SizedBox(height: 20),

          if (marketInfo.isNotEmpty) _buildProfileView(),
        ]),
      ),
    );
  }

  Widget _buildProfileView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(marketInfo["marketName"], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        Text("${marketInfo["district"]}, ${marketInfo["state"]}", style: TextStyle(color: Colors.grey[700])),
        const SizedBox(height: 16),

        _infoCard(),
        const SizedBox(height: 16),

        _contactCard(),
        const SizedBox(height: 16),

        _priceTable(),
        const SizedBox(height: 16),

        _imageSlider(),
        const SizedBox(height: 16),

        _marketMap(), // ✅ NEW MAP WIDGET
      ],
    );
  }


  Widget _infoCard() {
    return Card(
      child: ListTile(
        title: Text("Market Type: ${marketInfo["marketType"]}"),
        subtitle: Text("Timings: ${marketInfo["timings"]}"),
      ),
    );
  }

  Widget _contactCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(marketInfo["officerName"], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text(marketInfo["contact"]),
            Text(marketInfo["email"], style: TextStyle(color: Colors.blue)),
            const SizedBox(height: 10),
            Row(children: [
              ElevatedButton.icon(onPressed: () => _call(marketInfo["contact"]), icon: const Icon(Icons.call), label: const Text("Call")),
              const SizedBox(width: 10),
              ElevatedButton.icon(onPressed: () => _whatsapp(marketInfo["contact"]), icon: const Icon(Icons.chat), label: const Text("WhatsApp")),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _priceTable() {
    return Card(
      child: Column(
        children: [
          const ListTile(title: Text("Price Highlights")),
          ...marketInfo["priceHighlights"].map<Widget>((item) {
            IconData arrow = item["trend"] == "up"
                ? Icons.arrow_upward
                : item["trend"] == "down"
                ? Icons.arrow_downward
                : Icons.horizontal_rule;

            return ListTile(
              title: Text(item["item"]),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("₹${item["price"]}"),
                  const SizedBox(width: 6),
                  Icon(arrow, size: 18),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _imageSlider() {
    return SizedBox(
      height: 160,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: marketInfo["images"].map<Widget>((img) =>
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(img, width: 250, fit: BoxFit.cover),
              ),
            )).toList(),
      ),
    );
  }



  Widget _marketMap() {
    return SizedBox(
      height: 200,
      child: FlutterMap(
        options: MapOptions(
          initialCenter: LatLng(marketInfo["lat"], marketInfo["lng"]),
          initialZoom: 13,
        ),
        children: [
          TileLayer(
            urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
            userAgentPackageName: 'com.yourcompany.app',
          ),
          MarkerLayer(
            markers: [
              Marker(
                point: LatLng(marketInfo["lat"], marketInfo["lng"]),
                width: 50,
                height: 50,
                child: const Icon(
                  Icons.location_pin,
                  size: 40,
                  color: Colors.red,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }


}