import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class FeedbackSuggestionsScreen extends StatefulWidget {
  const FeedbackSuggestionsScreen({super.key});

  @override
  State<FeedbackSuggestionsScreen> createState() =>
      _FeedbackSuggestionsScreenState();
}

class _FeedbackSuggestionsScreenState
    extends State<FeedbackSuggestionsScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController mailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController subjectController = TextEditingController();
  final TextEditingController commentsController = TextEditingController();

  String? selectedState;
  String? selectedDistrict;
  String? selectedNature;

  final List<String> states = ['Tamil Nadu', 'Kerala'];
  final Map<String, List<String>> districts = {
    'Tamil Nadu': ['Chennai', 'Coimbatore', 'Madurai'],
    'Kerala': ['Kochi', 'Thiruvananthapuram'],
  };

  final List<String> natures = [
    'About Website',
    'Suggestions',
    'Mandi',
  ];

  bool isLoading = false;

  /// Function to send feedback to Node.js backend
  Future<void> sendFeedback() async {
    if (nameController.text.isEmpty ||
        mailController.text.isEmpty ||
        mobileController.text.isEmpty ||
        selectedState == null ||
        selectedDistrict == null ||
        selectedNature == null ||
        subjectController.text.isEmpty ||
        commentsController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('⚠ Please fill all the required fields'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() => isLoading = true);
    final url = Uri.parse('http://10.188.179.217:3000/feedback');

    final Map<String, dynamic> feedbackData = {
      'name': nameController.text,
      'mail': mailController.text,
      'mobile': mobileController.text,
      'state': selectedState,
      'district': selectedDistrict,
      'address': addressController.text,
      'nature': selectedNature,
      'subject': subjectController.text,
      'comments': commentsController.text,
    };

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(feedbackData),
      );

      setState(() => isLoading = false);

      if (response.statusCode == 201) {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("✅ Feedback Submitted"),
            content: const Text(
                "Thank you for your valuable feedback. We appreciate your time and suggestions!"),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("OK"),
              ),
            ],
          ),
        );

        // Clear form
        nameController.clear();
        mailController.clear();
        mobileController.clear();
        addressController.clear();
        subjectController.clear();
        commentsController.clear();
        setState(() {
          selectedState = null;
          selectedDistrict = null;
          selectedNature = null;
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content:
            Text('❌ Failed to send feedback (Code: ${response.statusCode})'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('⚠ Network Error: $e'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    List<String> availableDistricts =
    selectedState != null ? districts[selectedState]! : [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Feedback / Suggestions'),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      backgroundColor: Colors.green[50],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "We value your feedback 🌱",
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.green),
            ),
            const SizedBox(height: 8),
            const Text(
              "Please share your comments or suggestions to help us improve the Agmarknet experience.",
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 20),

            // 🧍 Name + Mail
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    controller: nameController,
                    label: "Name",
                    icon: Icons.person_outline,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildTextField(
                    controller: mailController,
                    label: "Mail",
                    icon: Icons.email_outlined,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            _buildTextField(
              controller: mobileController,
              label: "Mobile",
              icon: Icons.phone,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 10),

            // 📍 State + District
            Row(
              children: [
                Expanded(
                  child: _buildDropdown(
                    label: "Select State",
                    value: selectedState,
                    items: states,
                    onChanged: (val) {
                      setState(() {
                        selectedState = val;
                        selectedDistrict = null;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildDropdown(
                    label: "Select District",
                    value: selectedDistrict,
                    items: availableDistricts,
                    onChanged: (val) {
                      setState(() => selectedDistrict = val);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            _buildTextField(
              controller: addressController,
              label: "Address",
              icon: Icons.home_outlined,
            ),
            const SizedBox(height: 10),

            _buildDropdown(
              label: "Nature of Website",
              value: selectedNature,
              items: natures,
              onChanged: (val) {
                setState(() => selectedNature = val);
              },
            ),
            const SizedBox(height: 10),

            _buildTextField(
              controller: subjectController,
              label: "Subject",
              icon: Icons.subject_outlined,
            ),
            const SizedBox(height: 10),

            _buildTextField(
              controller: commentsController,
              label: "Comments",
              icon: Icons.comment_outlined,
              maxLines: 6,
            ),
            const SizedBox(height: 20),

            // 🔘 Submit Button
            Center(
              child: ElevatedButton.icon(
                onPressed: isLoading ? null : sendFeedback,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: isLoading
                    ? const SizedBox(
                  width: 20,
                  height: 20,
                  child:
                  CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                )
                    : const Icon(Icons.send),
                label: Text(isLoading ? "Sending..." : "Submit Feedback"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🧩 Reusable Widgets
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.green),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }

  Widget _buildDropdown({
    required String label,
    required String? value,
    required List<String> items,
    required void Function(String?) onChanged,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        filled: true,
        fillColor: Colors.white,
      ),
      items: items
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      onChanged: onChanged,
    );
  }
}
