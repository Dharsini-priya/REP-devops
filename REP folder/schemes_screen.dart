import 'package:flutter/material.dart';

class SchemesScreen extends StatefulWidget {
  const SchemesScreen({super.key});

  @override
  State<SchemesScreen> createState() => _SchemesScreenState();
}

class _SchemesScreenState extends State<SchemesScreen> {
  // ✅ Static data — No backend needed
  final List<Map<String, String>> schemes = [
    {
      'title': 'PM-Kisan Samman Nidhi Yojana',
      'details':
      'Provides ₹6000 per year to eligible farmers in three equal installments.',
      'eligibility':
      'Small and marginal farmers who own cultivable land are eligible.'
    },
    {
      'title': 'Pradhan Mantri Fasal Bima Yojana (PMFBY)',
      'details':
      'Crop insurance to protect farmers from yield loss due to drought, floods, or pests.',
      'eligibility':
      'All farmers including sharecroppers and tenant farmers can apply.'
    },
    {
      'title': 'Soil Health Card Scheme',
      'details':
      'Provides soil health cards to farmers to help understand soil nutrient status.',
      'eligibility': 'All farmers who cultivate agricultural land are eligible.'
    },
    {
      'title': 'Kisan Credit Card (KCC) Scheme',
      'details':
      'Provides easy credit access to farmers for purchasing inputs and other needs.',
      'eligibility':
      'Farmers involved in agriculture or allied activities like dairy or fisheries.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Government Schemes & Subsidies'),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        itemCount: schemes.length,
        itemBuilder: (context, index) {
          final scheme = schemes[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              title: Text(
                scheme['title']!,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.green),
              ),
              subtitle: Text(scheme['details']!),
              trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SchemeDetailsScreen(scheme: scheme),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// ✅ Separate Screen for Scheme Details + Eligibility Form
class SchemeDetailsScreen extends StatefulWidget {
  final Map<String, String> scheme;
  const SchemeDetailsScreen({super.key, required this.scheme});

  @override
  State<SchemeDetailsScreen> createState() => _SchemeDetailsScreenState();
}

class _SchemeDetailsScreenState extends State<SchemeDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController landSizeController = TextEditingController();
  bool isEligible = false;
  bool hasChecked = false;

  void checkEligibility() {
    final double landSize = double.tryParse(landSizeController.text) ?? 0;

    // Simple condition (you can customize this)
    if (widget.scheme['title']!.contains('PM-Kisan') && landSize <= 2.0) {
      setState(() {
        isEligible = true;
        hasChecked = true;
      });
    } else if (widget.scheme['title']!.contains('Fasal') && landSize > 0) {
      setState(() {
        isEligible = true;
        hasChecked = true;
      });
    } else {
      setState(() {
        isEligible = false;
        hasChecked = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.scheme['title']!),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.scheme['details']!,
                style:
                const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 12),
              Text(
                'Eligibility: ${widget.scheme['eligibility']}',
                style: const TextStyle(
                    fontSize: 15,
                    fontStyle: FontStyle.italic,
                    color: Colors.black87),
              ),
              const Divider(height: 24),
              const Text(
                'Check Your Eligibility',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green),
              ),
              const SizedBox(height: 10),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Farmer Name',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                      value!.isEmpty ? 'Enter your name' : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: landSizeController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Land Size (in acres)',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                      value!.isEmpty ? 'Enter land size' : null,
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          checkEligibility();
                        }
                      },
                      child: const Text('Check Eligibility'),
                    ),
                    const SizedBox(height: 20),
                    if (hasChecked)
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isEligible
                              ? Colors.green.shade100
                              : Colors.red.shade100,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          isEligible
                              ? '✅ You are eligible for this scheme! You can proceed to apply.'
                              : '❌ Sorry, you are not eligible for this scheme.',
                          style: TextStyle(
                            fontSize: 16,
                            color:
                            isEligible ? Colors.green.shade800 : Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
