import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:mime/mime.dart';
import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:uzhavan_app/role_selection_screen.dart';

// 📄 Screens
import 'screens/feedback_suggestions_screen.dart';
import 'screens/feedback_suggestions_screen.dart';
import 'screens/market_daily_data_entry_screen.dart';
import 'screens/performance_monitoring_screen.dart';
import 'screens/agro_news_screen.dart';
import 'screens/schemes_screen.dart';
import 'screens/faq_screen.dart';
import 'screens/dmi_portal_screen.dart';
import 'screens/market_insights_screen.dart';
import 'screens/marketing_boards_screen.dart';
import 'screens/food_outlook_detail.dart';
import 'screens/food_outlook_screen.dart';
import 'screens/market_profile_screen.dart';
import 'login_screen.dart';
import 'new_user_screen.dart';

// This is the bottom navigation bar widget from HomeScreenimport 'screens/schemes_screen.dart';
BottomAppBar buildBottomNavigationBar(BuildContext context) {
  return BottomAppBar(
    shape: const CircularNotchedRectangle(),
    notchMargin: 8,
    color: Colors.green,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        // 🏠 HOME
        IconButton(
          icon: const Icon(Icons.home, color: Colors.white),
          onPressed: () {
            Navigator.popUntil(context, (route) => route.isFirst);
          },
        ),

        const SizedBox(width: 40), // Space for FAB

        // 🏛 SCHEMES
        IconButton(
          icon: const Icon(Icons.account_balance, color: Colors.white),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SchemesScreen()),
            );
          },
        ),
      ],
    ),
  );
}



void main() {
  runApp(const UzhavanApp());
}

class UzhavanApp extends StatelessWidget {
  const UzhavanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Uzhavan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      home: RoleSelectionScreen(),
    );
  }
}

// ------------------ HOME SCREEN ------------------
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedLanguage = 'English';
  String temperature = '';
  String city = 'Pollachi';
  String weatherDescription = '';
  String iconCode = '';
  String highTemp = '';
  String lowTemp = '';

  final Map<String, Map<String, String>> localizedText = {
    'English': {
      'appTitle': 'Uzhavan',
      'marketPrices': 'Market Prices',
      'marketSubtitle': 'Get current crop prices',
      'agroNews': 'Agro News',
      'agroSubtitle': 'Latest agriculture updates',
      'diseaseRecognition': 'DISEASE RECOGNITION',
      'diseaseSubtitle': 'Upload or click a picture to get disease info',
      'high': 'H',
      'low': 'L',
    },
    'Hindi': {
      'appTitle': 'उझावन',
      'marketPrices': 'बाज़ार मूल्य',
      'marketSubtitle': 'वर्तमान फसल के भाव जानें',
      'agroNews': 'कृषि समाचार',
      'agroSubtitle': 'नवीनतम कृषि अपडेट',
      'diseaseRecognition': 'रोग पहचान',
      'diseaseSubtitle': 'बीमारी जानने के लिए फोटो अपलोड करें या क्लिक करें',
      'high': 'उच्च',
      'low': 'निम्न',
    },
  };

  final Map<String, String> weatherDescriptionsHindi = {
    'clear sky': 'साफ़ आसमान',
    'few clouds': 'कुछ बादल',
    'scattered clouds': 'बिखरे बादल',
    'broken clouds': 'टूटे बादल',
    'shower rain': 'बारिश की बौछार',
    'rain': 'बारिश',
    'thunderstorm': 'तूफ़ान',
    'snow': 'बर्फ़बारी',
    'mist': 'धुंध',
  };

  @override
  void initState() {
    super.initState();
    fetchWeather();
  }

  Future<void> fetchWeather() async {
    const apiKey = 'ee43c2cc1e3dfd3236b755c7c1d338a0';
    const cityName = 'Pollachi';
    final url =
        'https://api.openweathermap.org/data/2.5/weather?q=$cityName&units=metric&appid=$apiKey';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final main = data['main'];
        final weather = data['weather'][0];
        setState(() {
          city = data['name'];
          temperature = main['temp'].toStringAsFixed(0);
          highTemp = main['temp_max'].toStringAsFixed(0);
          lowTemp = main['temp_min'].toStringAsFixed(0);
          iconCode = weather['icon'];
          String desc = weather['description'];
          weatherDescription = selectedLanguage == 'Hindi'
              ? (weatherDescriptionsHindi[desc] ?? desc)
              : desc;
        });
      }
    } catch (e) {
      setState(() {
        temperature = 'N/A';
        weatherDescription = 'Unable to fetch';
      });
    }
  }

  void updateLanguage(String lang) {
    setState(() {
      selectedLanguage = lang;
      fetchWeather(); // refetch weather in chosen language
    });
  }

  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  // -------------------- Weather Card --------------------
  Widget buildWeatherCard() {
    final text = localizedText[selectedLanguage]!;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.green[700],
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left Column with weather info
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$temperature°',
                style: const TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                city,
                style: const TextStyle(
                    fontSize: 22,
                    color: Colors.white,
                    fontWeight: FontWeight.w500),
              ),
              Text(
                '$weatherDescription  ${text['high']}:$highTemp°  ${text['low']}:$lowTemp°',
                style: const TextStyle(fontSize: 16, color: Colors.white70),
              ),
            ],
          ),
          // Weather icon
          if (iconCode.isNotEmpty)
            Image.network(
              'https://openweathermap.org/img/wn/$iconCode@2x.png',
              width: 80,
              height: 80,
            )
          else
            const Icon(Icons.wb_sunny, color: Colors.white, size: 80),
        ],
      ),
    );
  }

  // -------------------- Language Toggle --------------------
  Widget buildLanguageToggle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.green, width: 2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () => updateLanguage('English'),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: selectedLanguage == 'English'
                      ? Colors.green
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  'ENG',
                  style: TextStyle(
                    color: selectedLanguage == 'English'
                        ? Colors.white
                        : Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const Text("|", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
            GestureDetector(
              onTap: () => updateLanguage('Hindi'),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: selectedLanguage == 'Hindi'
                      ? Colors.green
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  'हिंदी',
                  style: TextStyle(
                    color: selectedLanguage == 'Hindi'
                        ? Colors.white
                        : Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // -------------------- Feature Card --------------------
  Widget buildFeatureBox(
      String key,
      String subKey,
      IconData icon,
      Color color, {
        bool openMarketScreen = false,
        bool openDiseaseScreen = false,
        bool openAgroNewsScreen = false, // ✅ added new flag
        String? url,
      }) {
    final text = localizedText[selectedLanguage]!;

    return GestureDetector(
      onTap: () {
        if (openMarketScreen) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const MarketPricesScreen()),
          );
        } else if (openDiseaseScreen) {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => const DiseaseRecognitionScreen()),
          );
        } else if (openAgroNewsScreen) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AgroNewsScreen()), // ✅ new navigation
          );
        } else if (key == 'agroNews') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AgroNewsScreen()), // ❌ removed const
          );
        } else if (url != null) {
          _launchURL(url);
        }

      },
      child: Container(
        height: 150,
        width: 150,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Icon(icon, color: Colors.white, size: 36),
            ),
            const SizedBox(height: 8),
            Flexible(
              child: Text(
                text[key]!,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Flexible(
              child: Text(
                text[subKey]!,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.white70,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = localizedText[selectedLanguage]!;

    return Scaffold(
      appBar: AppBar(
        title: Text(text['appTitle']!),
        backgroundColor: Colors.green,
        actions: [buildLanguageToggle()],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            buildWeatherCard(),
            const SizedBox(height: 25),

            // 🟩 Market & Agro boxes
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                buildFeatureBox(
                  'marketPrices',
                  'marketSubtitle',
                  Icons.currency_rupee,
                  Colors.amber[600] ?? Colors.amber,
                  openMarketScreen: true,
                ),
                buildFeatureBox(
                  'agroNews',
                  'agroSubtitle',
                  Icons.public,
                  Colors.amber[700] ?? Colors.amber,
                  openAgroNewsScreen: true,
                ),
              ],
            ),

            const SizedBox(height: 25),

            // 🟢 Disease card (Full width)
            SizedBox(
              width: double.infinity,
              child: buildFeatureBox(
                'diseaseRecognition',
                'diseaseSubtitle',
                Icons.local_florist,
                Colors.green[700] ?? Colors.green,
                openDiseaseScreen: true,
              ),
            ),
          ],
        ),
      ),

      // 🟩 Bottom Navigation Bar
      bottomNavigationBar: buildBottomNavigationBar(context),

      // 🟢 Floating Action Button (centered camera)
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const DiseaseRecognitionScreen(),
            ),
          );
        },
        child: const Icon(Icons.camera_alt, color: Colors.green),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

}

// ------------------ MARKET PRICES SCREEN ------------------

class MarketPricesScreen extends StatefulWidget {
  const MarketPricesScreen({super.key});

  @override
  State<MarketPricesScreen> createState() => _MarketPricesScreenState();
}

class _MarketPricesScreenState extends State<MarketPricesScreen> {
  double _fontSize = 16;

  void _increaseFont() => setState(() => _fontSize += 2);
  void _decreaseFont() =>
      setState(() => _fontSize = (_fontSize > 10) ? _fontSize - 2 : _fontSize);
  void _resetFont() => setState(() => _fontSize = 16);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Market Prices'),
        backgroundColor: Colors.green[700],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🟩 Header with Font Controls
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.green[700],
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Font Size Control',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      _buildFontButton('A-', _decreaseFont),
                      const SizedBox(width: 6),
                      _buildFontButton('A', _resetFont),
                      const SizedBox(width: 6),
                      _buildFontButton('A+', _increaseFont),
                    ],
                  ),
                ],
              ),
            ),

            // 🖼 Carousel Section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: CarouselSlider(
                items: [
                  Image.asset('assets/market1.jpg',
                      fit: BoxFit.cover, width: double.infinity),
                  Image.asset('assets/market2.jpg',
                      fit: BoxFit.cover, width: double.infinity),
                  Image.asset('assets/market3.jpg',
                      fit: BoxFit.cover, width: double.infinity),
                ],
                options: CarouselOptions(
                  height: 200,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  viewportFraction: 1.0,
                  aspectRatio: 16 / 9,
                  autoPlayInterval: const Duration(seconds: 3),
                  autoPlayAnimationDuration:
                  const Duration(milliseconds: 800),
                  enableInfiniteScroll: true,
                ),
              ),
            ),

            // 🟨 About Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.green.shade700, width: 1.2),
                ),
                child: Text(
                  "📘 About Market Prices\n\n"
                      "The Market Prices section provides up-to-date information on agricultural commodities. "
                      "You can explore daily entries, analyze performance trends, and review forecasts for key crops. "
                      "Use this module to stay informed about fluctuations in agricultural markets.",
                  style: TextStyle(
                    fontSize: _fontSize,
                    color: Colors.green[900],
                    height: 1.5,
                  ),
                  textAlign: TextAlign.justify,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 📦 Navigation Boxes
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildOptionBox(context, 'Market Profile',
                      const MarketProfileScreen()),

                  _buildOptionBox(context, 'Market Daily Data Entry',
                      const DailyDataEntryScreen()),



                  _buildOptionBox(context, 'Market Insights',
                       MarketInsightsScreen()),

                  _buildOptionBox(context, 'DMI Portal',
                      const DmiPortalScreen()), // ✅ Corrected name

                  _buildOptionBox(context, 'Marketing Boards',
                      const MarketingBoardsScreen()),

                  _buildOptionBox(context, 'Food Outlook Screen',
                      const FoodOutlookScreen()),

                  _buildOptionBox(
                      context,
                      'Food Outlook Detail',
                      const FoodOutlookDetail(
                        cropName: 'Wheat',
                        color: Colors.green,
                      )),

                  _buildOptionBox(context, 'FAQ', const FAQScreen()),

                  _buildOptionBox(context, 'Feedback / Suggestions',
                      const FeedbackSuggestionsScreen()),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // 🔹 Font Control Button
  Widget _buildFontButton(String label, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.green[700],
        minimumSize: const Size(35, 35),
      ),
      child: Text(label),
    );
  }

  // 🔹 Navigation Box
  Widget _buildOptionBox(BuildContext context, String label, Widget screen) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
      },
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.green.shade700, width: 1.2),
        ),
        child: Text(
          "📍 $label",
          style: TextStyle(
            fontSize: _fontSize,
            color: Colors.green[800],
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

// ------------------ DISEASE RECOGNITION SCREEN ------------------

class DiseaseRecognitionScreen extends StatefulWidget {
  const DiseaseRecognitionScreen({super.key});

  @override
  State<DiseaseRecognitionScreen> createState() => _DiseaseRecognitionScreenState();
}

class _DiseaseRecognitionScreenState extends State<DiseaseRecognitionScreen> {
  File? _image;
  bool _isLoading = false;
  String? _diseaseName;
  String? _remedy;

  // 📸 Pick Image
  Future<void> pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
        _diseaseName = null;
        _remedy = null;
      });
    }
  }

  // 🔍 Analyze Image (Mock Recognition)
  Future<void> _recognizeDisease() async {
    if (_image == null) return;

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2)); // Mock delay
    setState(() {
      _diseaseName = "Leaf Spot";
      _remedy = "Use Mancozeb spray every 10 days.";
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Disease Recognition"),
        backgroundColor: Colors.green[700],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _image == null
                  ? const Text('No image selected.')
                  : Image.file(_image!, width: 250, height: 250),
              const SizedBox(height: 20),

              // 📱 Pick Buttons
              ElevatedButton(
                onPressed: () => pickImage(ImageSource.camera),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                child: const Text('Take Photo'),
              ),
              ElevatedButton(
                onPressed: () => pickImage(ImageSource.gallery),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                child: const Text('Choose from Gallery'),
              ),
              const SizedBox(height: 20),

              // 🔍 Analyze Button
              ElevatedButton(
                onPressed: (_image == null || _isLoading) ? null : _recognizeDisease,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                ),
                child: const Text("Analyze Disease"),
              ),
              const SizedBox(height: 20),

              // ⏳ Results
              if (_isLoading)
                const CircularProgressIndicator()
              else if (_diseaseName != null)
                Card(
                  color: Colors.green[50],
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Text(
                          "🌿 Disease: $_diseaseName",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text("💊 Remedy: $_remedy"),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}